// Azure App Configuration (shared across workloads)
output "app_configuration" {
  description = "App Configuration endpoint and identifiers."
  value = {
    name                = azurerm_app_configuration.app_configuration.name
    id                  = azurerm_app_configuration.app_configuration.id
    endpoint            = azurerm_app_configuration.app_configuration.endpoint
    resource_group_name = azurerm_app_configuration.app_configuration.resource_group_name
    location            = azurerm_app_configuration.app_configuration.location
  }
}

// User Assigned Identities keyed by workload/environment
output "managed_identities" {
  description = "Managed identities with id, client_id, and principal_id keyed by identity name."
  value = {
    for key, identity in azurerm_user_assigned_identity.managed :
    key => {
      id           = identity.id
      client_id    = identity.client_id
      principal_id = identity.principal_id
    }
  }
}

output "api_management" {
  description = "API Management instance details for downstream consumers."
  value = {
    name                = azurerm_api_management.apim.name
    id                  = azurerm_api_management.apim.id
    resource_group_name = azurerm_api_management.apim.resource_group_name
    location            = azurerm_api_management.apim.location
    gateway_url         = azurerm_api_management.apim.gateway_url
  }
}

output "sql_admin_group" {
  description = "Details for the SQL administrator Azure AD group."
  value = {
    display_name = azuread_group.sql_admin_group.display_name
    object_id    = azuread_group.sql_admin_group.object_id
  }
}

output "sql_repository_readers_group" {
  description = "Details for the SQL repository readers Azure AD group."
  value = {
    display_name = azuread_group.sql_repository_readers_group.display_name
    object_id    = azuread_group.sql_repository_readers_group.object_id
  }
}

output "sql_repository_writers_group" {
  description = "Details for the SQL repository writers Azure AD group."
  value = {
    display_name = azuread_group.sql_repository_writers_group.display_name
    object_id    = azuread_group.sql_repository_writers_group.object_id
  }
}

output "repository_api" {
  description = "Repository API app registration and service principal metadata for downstream consumers."
  value = {
    application = {
      id                     = azuread_application.repository_api_application.id
      object_id              = azuread_application.repository_api_application.object_id
      client_id              = azuread_application.repository_api_application.client_id
      display_name           = azuread_application.repository_api_application.display_name
      primary_identifier_uri = one(azuread_application.repository_api_application.identifier_uris)
    }
    service_principal = {
      object_id = azuread_service_principal.repository_api_service_principal.object_id
    }
    api_management = {
      root_path = "repository"
      endpoint  = "${azurerm_api_management.apim.gateway_url}/repository"
    }
  }
}

output "servers_integration_api" {
  description = "Servers Integration API app registration and service principal metadata for downstream consumers."
  value = {
    application = {
      id                     = azuread_application.servers_integration_api_application.id
      object_id              = azuread_application.servers_integration_api_application.object_id
      client_id              = azuread_application.servers_integration_api_application.client_id
      display_name           = azuread_application.servers_integration_api_application.display_name
      primary_identifier_uri = one(azuread_application.servers_integration_api_application.identifier_uris)
    }
    service_principal = {
      object_id = azuread_service_principal.servers_integration_api_service_principal.object_id
    }
    api_management = {
      root_path = "servers-integration"
      endpoint  = "${azurerm_api_management.apim.gateway_url}/servers-integration"
    }
  }
}

output "sync_api" {
  description = "Sync API app registration and service principal metadata for downstream consumers."
  value = {
    application = {
      id                     = azuread_application.sync_api_application.id
      object_id              = azuread_application.sync_api_application.object_id
      client_id              = azuread_application.sync_api_application.client_id
      display_name           = azuread_application.sync_api_application.display_name
      primary_identifier_uri = one(azuread_application.sync_api_application.identifier_uris)
    }
    service_principal = {
      object_id = azuread_service_principal.sync_api_service_principal.object_id
    }
    api_management = {
      root_path = "sync"
      endpoint  = "${azurerm_api_management.apim.gateway_url}/sync/v1"
    }
  }
}

output "server_events_api" {
  description = "Server Events API app registration and service principal metadata for downstream consumers."
  value = {
    application = {
      id                     = azuread_application.server_events_api_application.id
      object_id              = azuread_application.server_events_api_application.object_id
      client_id              = azuread_application.server_events_api_application.client_id
      display_name           = azuread_application.server_events_api_application.display_name
      primary_identifier_uri = one(azuread_application.server_events_api_application.identifier_uris)
    }
    service_principal = {
      object_id = azuread_service_principal.server_events_api_service_principal.object_id
    }
    api_management = {
      root_path = "ingest"
      endpoint  = "${azurerm_api_management.apim.gateway_url}/ingest"
    }
  }
}

output "cod4x_plugin_api" {
  description = "CoD4x plugin APIM access metadata for downstream consumers (subscription-key model)."
  value = {
    api_management = {
      root_path = "ingest"
      endpoint  = "${azurerm_api_management.apim.gateway_url}/ingest"
    }
    product_id             = azurerm_api_management_product.cod4x_plugin.product_id
    legacy_subscription_id = basename(azurerm_api_management_subscription.cod4x_plugin.id)
  }
}

output "shared_key_vault" {
  description = "Shared Key Vault for cross-application secrets referenced via App Configuration."
  value = {
    id                  = azurerm_key_vault.shared.id
    name                = azurerm_key_vault.shared.name
    resource_group_name = azurerm_key_vault.shared.resource_group_name
  }
}

output "game_server_credentials_key_vault" {
  description = "Dedicated Key Vault used by the Repository API for game-server credentials."
  value = {
    id                  = azurerm_key_vault.game_server_credentials.id
    name                = azurerm_key_vault.game_server_credentials.name
    resource_group_name = azurerm_key_vault.game_server_credentials.resource_group_name
    vault_uri           = azurerm_key_vault.game_server_credentials.vault_uri
  }
}
