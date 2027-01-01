resource "azurerm_app_configuration_key" "config_keys" {
  for_each = { for each in local.config_keys : each.key => each }

  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = each.value.key_name
  label = each.value.label
  value = each.value.value
}

resource "azurerm_app_configuration_key" "config_secret_keys" {
  for_each = { for each in local.config_secret_keys : each.key => each }

  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = each.value.key_name
  label = each.value.label

  vault_key_reference = azurerm_key_vault_secret.config_secret[each.value.key].versionless_id
}

// Dynamic keys from resources created in this repository
// Repository Web API V1
resource "azurerm_app_configuration_key" "repository_webapi_audience_v1" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.repository_webapi_namespace_v1}:AzureAd:Audience"
  label = var.environment
  value = format("api://%s/%s", data.azuread_client_config.current.tenant_id, local.app_registration_name)
}

resource "azurerm_app_configuration_key" "repository_webapi_client_id_v1" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.repository_webapi_namespace_v1}:AzureAd:ClientId"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.repository_webapi_app_client_id_v1.versionless_id
}

resource "azurerm_app_configuration_key" "repository_webapi_client_secret_v1" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.repository_webapi_namespace_v1}:AzureAd:ClientSecret"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.repository_webapi_app_password_v1.versionless_id
}

resource "azurerm_app_configuration_key" "repository_game_server_credentials_key_vault_endpoint" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.repository_webapi_namespace_v1}:GameServerCredentials:KeyVaultEndpoint"
  label = var.environment
  value = azurerm_key_vault.game_server_credentials.vault_uri
}

// Repository Web API V2
resource "azurerm_app_configuration_key" "repository_webapi_audience_v2" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.repository_webapi_namespace_v2}:AzureAd:Audience"
  label = var.environment
  value = format("api://%s/%s", data.azuread_client_config.current.tenant_id, local.app_registration_name)
}

resource "azurerm_app_configuration_key" "repository_webapi_client_id_v2" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.repository_webapi_namespace_v2}:AzureAd:ClientId"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.repository_webapi_app_client_id_v2.versionless_id
}

resource "azurerm_app_configuration_key" "repository_webapi_client_secret_v2" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.repository_webapi_namespace_v2}:AzureAd:ClientSecret"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.repository_webapi_app_password_v2.versionless_id
}

// Servers Integration API
resource "azurerm_app_configuration_key" "servers_integration_audience" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.servers_integration_namespace}:AzureAd:Audience"
  label = var.environment
  value = format("api://%s/%s", data.azuread_client_config.current.tenant_id, local.servers_integration_app_registration_name)
}

resource "azurerm_app_configuration_key" "servers_integration_client_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.servers_integration_namespace}:AzureAd:ClientId"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.servers_integration_app_client_id.versionless_id
}

resource "azurerm_app_configuration_key" "servers_integration_client_secret" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.servers_integration_namespace}:AzureAd:ClientSecret"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.servers_integration_app_client_secret.versionless_id
}

// Sync App
resource "azurerm_app_configuration_key" "sync_app_audience" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.sync_app_namespace}:AzureAd:Audience"
  label = var.environment
  value = format("api://%s/%s", data.azuread_client_config.current.tenant_id, local.sync_app_registration_name)
}

resource "azurerm_app_configuration_key" "sync_app_client_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.sync_app_namespace}:AzureAd:ClientId"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.sync_app_client_id.versionless_id
}

// Repository Integration Tests
resource "azurerm_app_configuration_key" "repository_integration_tests_client_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.repository_integration_tests_namespace}:AzureAd:ClientId"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.repository_integration_tests_app_client_id.versionless_id
}

resource "azurerm_app_configuration_key" "repository_integration_tests_client_secret" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${local.repository_integration_tests_namespace}:AzureAd:ClientSecret"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.repository_integration_tests_app_client_secret.versionless_id
}

// Content Safety configuration
resource "azurerm_app_configuration_key" "content_safety_endpoint" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ContentSafety:Endpoint"
  label = var.environment
  value = azurerm_cognitive_account.content_safety.endpoint
}

resource "azurerm_app_configuration_key" "content_safety_bot_admin_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ContentSafety:BotAdminId"
  label = var.environment
  value = "21145"
}

resource "azurerm_app_configuration_key" "content_safety_new_player_window_days" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ContentSafety:NewPlayerWindowDays"
  label = var.environment
  value = "7"
}

resource "azurerm_app_configuration_key" "content_safety_min_message_length" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ContentSafety:MinMessageLength"
  label = var.environment
  value = "5"
}

resource "azurerm_app_configuration_key" "content_safety_moderate_chat_tag_name" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ContentSafety:ModerateChatTagName"
  label = var.environment
  value = "moderate-chat"
}

resource "azurerm_app_configuration_feature" "chat_toxicity_detection" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  name        = "EventIngest.ChatToxicityDetection"
  label       = var.environment
  enabled     = true
  description = "Enable AI-powered chat toxicity detection in server events pipeline"
}

// Server events command freshness configuration (Phase 4 staleness policy)
resource "azurerm_app_configuration_key" "server_events_commands_freshness_default_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.server_events_namespace}:Commands:Freshness:DefaultSeconds"
  label = var.environment
  value = "5"
}

resource "azurerm_app_configuration_key" "server_events_commands_freshness_readonly_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.server_events_namespace}:Commands:Freshness:ReadOnlySeconds"
  label = var.environment
  value = "5"
}

resource "azurerm_app_configuration_key" "server_events_commands_freshness_mutating_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "${local.server_events_namespace}:Commands:Freshness:MutatingSeconds"
  label = var.environment
  value = "3"
}

// CoD4x plugin runtime config for portal-server-agent
resource "azurerm_app_configuration_key" "server_agent_cod4x_plugin_ingest_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "XtremeIdiots.Portal.Server.Agent.App:CoD4xPlugin:IngestBaseUrl"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.cod4x_plugin_ingest_api_endpoint.versionless_id
}

resource "azurerm_app_configuration_key" "server_agent_cod4x_plugin_ingest_subscription_key" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "XtremeIdiots.Portal.Server.Agent.App:CoD4xPlugin:IngestSubscriptionKey"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.cod4x_plugin_ingest_subscription_key.versionless_id
}

resource "azurerm_app_configuration_key" "server_agent_cod4x_plugin_refresh_interval_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:CoD4xPlugin:RefreshIntervalSeconds"
  label = var.environment
  value = "120"
}

resource "azurerm_app_configuration_key" "server_agent_cod4x_plugin_credentials_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:CoD4xPluginCredentials:Enabled"
  label = var.environment
  value = var.environment == "prd" ? "true" : "false"
}

resource "azurerm_app_configuration_key" "server_agent_cod4x_plugin_credentials_api_management_resource_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:CoD4xPluginCredentials:ApiManagementResourceId"
  label = var.environment
  value = azurerm_api_management.apim.id
}

resource "azurerm_app_configuration_key" "server_agent_cod4x_plugin_credentials_product_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:CoD4xPluginCredentials:ProductId"
  label = var.environment
  value = azurerm_api_management_product.cod4x_plugin.product_id
}

resource "azurerm_app_configuration_key" "server_agent_voice_collector_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:VoiceCollector:Enabled"
  label = var.environment
  value = var.environment == "prd" ? "true" : "false"
}

resource "azurerm_app_configuration_key" "server_agent_voice_collector_connection_identity_verified" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:VoiceCollector:ConnectionIdentityVerified"
  label = var.environment
  value = var.environment == "prd" ? "true" : "false"
}

resource "azurerm_app_configuration_key" "server_agent_voice_collector_poll_interval_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:VoiceCollector:PollIntervalSeconds"
  label = var.environment
  value = "60"
}

resource "azurerm_app_configuration_key" "server_agent_voice_collector_command_interval_milliseconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Server.Agent.App:VoiceCollector:CommandIntervalMilliseconds"
  label = var.environment
  value = "1000"
}

// Portal Web application configuration (non-secret values)
resource "azurerm_app_configuration_key" "portal_web_repository_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "RepositoryApi:BaseUrl"
  label = var.environment
  value = "${azurerm_api_management.apim.gateway_url}/repository"
}

resource "azurerm_app_configuration_key" "portal_web_repository_audience" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "RepositoryApi:ApplicationAudience"
  label = var.environment
  value = one(azuread_application.repository_api_application.identifier_uris)
}

resource "azurerm_app_configuration_key" "portal_web_servers_integration_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ServersIntegrationApi:BaseUrl"
  label = var.environment
  value = "${azurerm_api_management.apim.gateway_url}/servers-integration"
}

resource "azurerm_app_configuration_key" "portal_web_servers_integration_audience" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ServersIntegrationApi:ApplicationAudience"
  label = var.environment
  value = one(azuread_application.servers_integration_api_application.identifier_uris)
}

// Sync API configuration keys (for portal-web to call portal-sync)
resource "azurerm_app_configuration_key" "portal_web_sync_api_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "SyncApi:BaseUrl"
  label = var.environment
  value = "${azurerm_api_management.apim.gateway_url}/sync/v1"
}

resource "azurerm_app_configuration_key" "portal_web_sync_api_audience" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "SyncApi:ApplicationAudience"
  label = var.environment
  value = one(azuread_application.sync_api_application.identifier_uris)
}

// Shared configuration keys (used by multiple portal-* applications)
resource "azurerm_app_configuration_key" "shared_forums_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:BaseUrl"
  label = var.environment
  value = "https://www.xtremeidiots.com"
}

resource "azurerm_app_configuration_key" "shared_forums_api_key" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "XtremeIdiots:Forums:ApiKey"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.shared_forums_api_key.versionless_id
}

resource "azurerm_app_configuration_key" "shared_ftp_certificate_thumbprint" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:FtpCertificateThumbprint"
  label = var.environment
  value = "65173167144EA988088DA20915ABB83DB27645FA"
}

// Shared URL configuration keys
resource "azurerm_app_configuration_key" "shared_forums_topic_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:TopicBaseUrl"
  label = var.environment
  value = "https://www.xtremeidiots.com/forums/topic/"
}

resource "azurerm_app_configuration_key" "shared_portal_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:PortalBaseUrl"
  label = var.environment
  value = "https://portal.xtremeidiots.com"
}

resource "azurerm_app_configuration_key" "shared_proxycheck_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ProxyCheck:BaseUrl"
  label = var.environment
  value = "https://proxycheck.io/v2/"
}

resource "azurerm_app_configuration_key" "shared_gametracker_banner_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "GameTracker:BannerBaseUrl"
  label = var.environment
  value = "https://cache.gametracker.com/server_info/"
}

resource "azurerm_app_configuration_key" "shared_gametracker_map_image_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "GameTracker:MapImageBaseUrl"
  label = var.environment
  value = "https://image.gametracker.com/images/maps/160x120/"
}

resource "azurerm_app_configuration_key" "shared_gametracker_server_info_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "GameTracker:ServerInfoBaseUrl"
  label = var.environment
  value = "https://www.gametracker.com/server_info/"
}

// GeoLocation API configuration (shared values)
resource "azurerm_app_configuration_key" "geo_location_base_url" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "GeoLocationApi:BaseUrl"
  label = var.environment
  value = var.geo_location_api.base_url
}

resource "azurerm_app_configuration_key" "geo_location_audience" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "GeoLocationApi:ApplicationAudience"
  label = var.environment
  value = var.geo_location_api.application_audience
}

// GeoLocation API key — per-consumer App Config KV references
// Each consuming app loads its own app-scoped prefix and trims it,
// so the key resolves to "GeoLocationApi:ApiKey" in the app's IConfiguration.
resource "azurerm_app_configuration_key" "geo_location_api_key" {
  for_each = var.geo_location_api.consumers

  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "${each.value.app_config_prefix}:GeoLocationApi:ApiKey"
  label = var.environment

  vault_key_reference = each.value.keyvault_secret_uri
}

// Google configuration (Maps API key, Analytics ID)
resource "azurerm_app_configuration_key" "shared_google_maps_api_key" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key                 = "Google:MapsApiKey"
  type                = "vault"
  label               = var.environment
  vault_key_reference = azurerm_key_vault_secret.shared_google_maps_api_key.versionless_id
}

resource "azurerm_app_configuration_key" "shared_external_widget_hmac_secret" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  type = "vault"

  key   = "XtremeIdiots:ExternalWidget:HmacSecret"
  label = var.environment

  vault_key_reference = azurerm_key_vault_secret.shared_external_widget_hmac_secret.versionless_id
}

resource "azurerm_app_configuration_key" "shared_google_analytics_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "Google:AnalyticsId"
  label = var.environment
  value = "G-F10FZ2SV5E"
}

// SQL resilience configuration (shared across portal-repository V1 and V2)
resource "azurerm_app_configuration_key" "shared_sql_retry_count" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "SqlResilience:RetryCount"
  label = var.environment
  value = "3"
}

resource "azurerm_app_configuration_key" "shared_sql_retry_delay_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "SqlResilience:RetryDelaySeconds"
  label = var.environment
  value = "5"
}

resource "azurerm_app_configuration_key" "shared_sql_command_timeout_seconds" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "SqlResilience:CommandTimeoutSeconds"
  label = var.environment
  value = "180"
}

// Data retention configuration (per-app)
resource "azurerm_app_configuration_key" "data_retention_recent_players_days" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Repository.Api.V1:DataRetention:RecentPlayersDays"
  label = var.environment
  value = "7"
}

resource "azurerm_app_configuration_key" "data_retention_inactive_player_days" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots.Portal.Repository.Api.V1:DataRetention:InactivePlayerDays"
  label = var.environment
  value = "14"
}

// Forum ID configuration — shared business constants
resource "azurerm_app_configuration_key" "shared_forums_default_admin_user_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:DefaultAdminUserId"
  label = var.environment
  value = "21145"
}

resource "azurerm_app_configuration_key" "shared_forums_default_temp_ban_days" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:DefaultTempBanDays"
  label = var.environment
  value = "7"
}

resource "azurerm_app_configuration_key" "shared_forums_default_forum_id" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:DefaultForumId"
  label = var.environment
  value = "28"
}

// Forum IDs for admin logs (observations, kicks, warnings) per game type
resource "azurerm_app_configuration_key" "forums_admin_logs" {
  for_each = {
    CallOfDuty2 = "58"
    CallOfDuty4 = "59"
    CallOfDuty5 = "60"
    Insurgency  = "264"
    Minecraft   = "265"
    Rust        = "256"
    Arma        = "252"
  }

  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:AdminLogs:${each.key}"
  label = var.environment
  value = each.value
}

// Forum IDs for bans (temp bans, permanent bans) per game type
resource "azurerm_app_configuration_key" "forums_bans" {
  for_each = {
    CallOfDuty2 = "68"
    CallOfDuty4 = "69"
    CallOfDuty5 = "70"
    Insurgency  = "169"
    Minecraft   = "144"
    Rust        = "260"
    Arma        = "259"
  }

  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "XtremeIdiots:Forums:Bans:${each.key}"
  label = var.environment
  value = each.value
}

// Application Insights telemetry filter configuration (MX.Observability.ApplicationInsights)
// Shared across all portal apps via ApplicationInsights:* selector.
// See: https://github.com/frasermolyneux/observability-appinsights

// ── Global ──
resource "azurerm_app_configuration_key" "telemetry_filter_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Enabled"
  label = var.environment
  value = "true"
}

// ── Dependencies ──
resource "azurerm_app_configuration_key" "telemetry_filter_dep_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:Enabled"
  label = var.environment
  value = "true"
}

resource "azurerm_app_configuration_key" "telemetry_filter_dep_threshold" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:DurationThresholdMs"
  label = var.environment
  value = "999999"
}

resource "azurerm_app_configuration_key" "telemetry_filter_dep_filter_all" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:FilterAllTypes"
  label = var.environment
  value = "true"
}

resource "azurerm_app_configuration_key" "telemetry_filter_dep_excluded_types" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:ExcludedTypes"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_dep_excluded_prefixes" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:ExcludedTypePrefixes"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_dep_ignored_targets" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:IgnoredTargets"
  label = var.environment
  value = "localhost,127.0.0.1"
}

resource "azurerm_app_configuration_key" "telemetry_filter_dep_retained_codes" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Dependencies:RetainedResultCodes"
  label = var.environment
  value = "429,503"
}

// ── Requests ──
resource "azurerm_app_configuration_key" "telemetry_filter_req_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:Enabled"
  label = var.environment
  value = "true"
}

resource "azurerm_app_configuration_key" "telemetry_filter_req_threshold" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:DurationThresholdMs"
  label = var.environment
  value = "500"
}

resource "azurerm_app_configuration_key" "telemetry_filter_req_success_only" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:SuccessOnly"
  label = var.environment
  value = "true"
}

resource "azurerm_app_configuration_key" "telemetry_filter_req_excluded_paths" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:ExcludedPaths"
  label = var.environment
  value = "/health/live,/health/ready"
}

resource "azurerm_app_configuration_key" "telemetry_filter_req_excluded_methods" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:ExcludedHttpMethods"
  label = var.environment
  value = "OPTIONS,HEAD"
}

resource "azurerm_app_configuration_key" "telemetry_filter_req_retained_codes" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:RetainedStatusCodes"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_req_retained_ranges" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Requests:RetainedStatusCodeRanges"
  label = var.environment
  value = "400-599"
}

// ── Traces ──
resource "azurerm_app_configuration_key" "telemetry_filter_trace_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Traces:Enabled"
  label = var.environment
  value = "true"
}

resource "azurerm_app_configuration_key" "telemetry_filter_trace_min_severity" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Traces:MinSeverity"
  label = var.environment
  value = "Warning"
}

resource "azurerm_app_configuration_key" "telemetry_filter_trace_retain_categories" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Traces:AlwaysRetainCategories"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_trace_excluded_categories" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Traces:ExcludedCategories"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_trace_excluded_messages" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:Traces:ExcludedMessageContains"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_custom_events_enabled" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:CustomEvents:Enabled"
  label = var.environment
  value = "true"
}

resource "azurerm_app_configuration_key" "telemetry_filter_custom_events_allowed_names" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:CustomEvents:AllowedNames"
  label = var.environment
  value = ""
}

resource "azurerm_app_configuration_key" "telemetry_filter_custom_events_allowed_prefixes" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "ApplicationInsights:TelemetryFilter:CustomEvents:AllowedNamePrefixes"
  label = var.environment
  value = "Audit:"
}

// Sentinel key for dynamic configuration refresh
// Update the value (to any new value) after making configuration changes
// to trigger all portal-* apps to reload their configuration.
resource "azurerm_app_configuration_key" "sentinel" {
  configuration_store_id = azurerm_app_configuration.app_configuration.id

  key   = "Sentinel"
  label = var.environment
  value = timestamp()

  depends_on = [azurerm_app_configuration_key.config_keys]
}
