# Development Workflows

Terraform-only repository for portal-environments (identities, app registrations, permissions). Branch strategy, triggers, and flows below.

## Branch Strategy & Triggers

### Feature Development (feature/*, bugfix/*, hotfix/*)
- **build-and-test.yml**: Runs on pushes to these branches changing `terraform/**` or the build workflow
  - Executes `feature-terraform-plan-dev`, separate from the required PR check
  - No apply or production steps

### Pull requests

`pr-verify.yml` handles source events. `pr-controls.yml` handles `labeled` and `unlabeled` in a separate check suite so a metadata update cannot replace the source suite GitHub evaluates for merge. Both skip Terraform jobs on drafts. For non-draft PRs:

| Event | Development | Production |
| --- | --- | --- |
| `opened`, `synchronize`, `reopened`, `ready_for_review` | Full Dev plan unless `deploy-dev` is present; with it, plan/apply for non-Dependabot authors only | Full plan only with `run-prd-plan` |
| Add `deploy-dev` | Plan/apply for non-Dependabot authors only | None |
| Remove `deploy-dev` | Fresh full Dev plan | None |
| Add `run-prd-plan` | None | Full plan |
| Remove `run-prd-plan` or add/remove any other label | None | None |

Only the changed label can request work, even if another control label is present. PR Controls skips unrelated events and calls the local PR Verify workflow only for the three supported operations. The called jobs check the original `pull_request` event and eligibility again. They keep their existing environment, identity and permissions; no secrets are inherited.

Each accepted control run has its own concurrency group so it cannot replace a pending source run or another label request. PR jobs share the existing Dev and Prd locks and use `queue: max` to wait rather than replace pending work (up to 100 pending per group).

Only the four source events in the first row run the required `terraform-plan-dev` check on non-draft PRs. It has no cloud access and checks the results of the existing Dev jobs: `dev-preview` must succeed without `deploy-dev`, or `terraform-plan-and-apply-dev` must succeed with it. The other job must be skipped. Failure, cancellation or two skips cannot pass. A Dependabot PR with `deploy-dev` therefore fails this check rather than applying.

Label changes never replace that check. Removing `deploy-dev` starts a fresh `dev-preview`, but does not clear a failed source check. After correcting labels, a new source event (for example, reopening the PR) is needed to evaluate the current selection. Wait for any requested deployment or Prd plan separately.

### Main Branch (on merge)
- **deploy-prd.yml**: Promotion pipeline
  - Dev plan/apply → Prd plan/apply
  - Triggers: push to `main` changing `terraform/**` (including Maps integration) or this workflow, manual dispatch
  - Weekly schedule (Wednesday 1am UTC) runs Prd only
  - All plans are untargeted; applies use the saved plan
  - Workflow-level concurrency prevents overlapping runs

### On-Demand
- **deploy-dev.yml**: Manual dispatch to refresh Development (plan+apply)
- **devops-secure-scanning.yml**: Security scanning per repo schedule

### Native Portal map downloads

The `web` consumer in `maps_api_integration.tf` grants the existing Portal web
managed identity only `Maps.Read` and installs `RedirectApi:BaseUrl` and
`RedirectApi:ApplicationAudience` in `XtremeIdiots.Portal.Web` for each
environment. The `sync` and `servers_integration` consumers retain their own
`Maps.Read` bindings and `RedirectApi` configuration. Changes follow the normal
full PR plans and Development-to-Production promotion; no bootstrap label,
targeted deployment scope, or workflow-disable procedure is needed.

This assignment does not grant user impersonation or administration by itself.
The Maps workload must separately allowlist the exact Portal principal IDs and
HTTPS browser origins for its read-only delegation/download contract. Deploy
that contract before deploying the Portal UI. Portal derives forum identity
from its existing authenticated session; anonymous users retain anonymous
quotas. File and ZIP bytes travel directly from Maps, not through App Service.

### CoD4x plugin subscriptions

The server-agent identity receives the platform-workloads custom role
`CoD4x Plugin Subscription Manager <environment>` at the APIM resource scope.
Deploy that role in each environment before planning or applying this stack.
The role can manage subscriptions throughout that APIM instance, not only the
CoD4x product; the agent must restrict its operations to its own per-server
subscriptions.

Agent configuration supplies the APIM resource ID and product ID, with
`CoD4xPluginCredentials:Enabled` enabled only in production. Deploy activation
only after the agent, plugin, and gateway are ready for per-server credentials.
The Agent binds credential options at startup, so activation also requires a
new Agent revision or restart through its normal deployment workflow.

The `cod4x_plugin_api.legacy_subscription_id` output contains the existing
shared subscription's actual APIM SID, not a key. Deploy this output before
the Server Events stack consumes it for its explicitly enabled temporary
migration exception. This stack retains the shared subscription; dynamically
created per-server subscriptions are managed by the agent, not Terraform.

### TeamSpeak voice collection

The agent's environment-labelled VoiceCollector settings are initially disabled,
with connection identity unverified, a 60-second polling interval and a
1000-millisecond command interval. Before activation, GeoLocation must provision
dedicated agent consumers for both environments; add their resulting
Key Vault secret URIs to the corresponding `geo_location_api.consumers` entries
using the `XtremeIdiots.Portal.Server.Agent.App` prefix. Do not reuse another
consumer's subscription.

Production configures `XtremeIdiots.Portal.Web:Voice:ServerId` to the existing
TeamSpeak server record; Dev leaves it unset because it has no corresponding
record. The environment-labelled Sentinel is updated after the JSON configuration
keys, triggering request-driven Portal refresh after its five-minute interval.
The [Portal TeamSpeak guide](https://github.com/frasermolyneux/portal-web/blob/main/docs/teamspeak.md)
describes the views and verification.
The [agent activation handoff](https://github.com/frasermolyneux/portal-server-agent/blob/main/docs/teamspeak-collector.md#activation-and-portal-environments-handoff)
describes the account, public outbound TCP 10022, identity verification and
other prerequisites; setting these options does not activate collection.

## Standard Developer Flow

```bash
terraform -chdir=terraform init -lockfile=readonly -backend-config=backends/dev.backend.hcl
terraform -chdir=terraform plan -var-file=tfvars/dev.tfvars
```

### Feature Branch → PR → Merge Flow

```mermaid
graph TD
    A[Create feature branch] --> B[Commit changes]
    B --> C{Push to feature/*}
    C -->|Matching paths| D["build-and-test (Dev plan)"]
    D --> E[Open PR to main]
    E --> F[Non-draft PR verification]
    F --> G[Dev plan or requested Dev plan/apply]
    G --> H{run-prd-plan present or added?}
    H -->|Yes| I[Prd TF Plan]
    H -->|No| J[Review & Approve]
    I --> J
    J --> K[Merge PR]
    K -->|Terraform or deploy-prd workflow changed| L[deploy-prd triggers]
    L --> M[Dev Apply]
    M --> N[Prd Apply]
    
    style D fill:#e1f5ff
    style F fill:#e1f5ff
    style L fill:#ffe1e1
    style M fill:#90EE90
    style N fill:#FFB6C1
```

### Infrastructure Notes
- OIDC auth with GitHub environment variables: `AZURE_CLIENT_ID`, `AZURE_TENANT_ID`, `AZURE_SUBSCRIPTION_ID`
- Concurrency groups: `${{ github.repository }}-dev` and `${{ github.repository }}-prd`
- Prd plan is opt-in via `run-prd-plan`; Dev plans run on non-draft PRs unless `deploy-dev` selects Dev plan/apply (non-dependabot only)

## Quick Reference

| Scenario           | Workflow       | Trigger                | Terraform     | Deploy |
| ------------------ | -------------- | ---------------------- | ------------- | ------ |
| Feature commit     | build-and-test | Push to feature/*      | Dev plan      | ❌      |
| PR validation and controls | pr-verify, pr-controls | [PR events](#pull-requests) | Dev and optional Prd plans | Dev only with `deploy-dev` for non-Dependabot authors |
| Infrastructure merge | deploy-prd   | Terraform or `deploy-prd.yml` push to main | Dev+Prd apply | ✅ |
| Weekly production refresh | deploy-prd | Wed 1am UTC         | Prd apply     | ✅      |
| Manual dev refresh | deploy-dev     | Manual dispatch        | Dev apply     | ✅      |

## Environment Variables

Defined in GitHub environments:
- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`
