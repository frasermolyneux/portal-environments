resource "azurerm_role_assignment" "managed_identity_app_config_reader" {
  for_each = {
    for key, identity in local.managed_identities :
    key => identity
    if identity.app_config_reader
  }

  scope                = azurerm_app_configuration.app_configuration.id
  role_definition_name = "App Configuration Data Reader"
  principal_id         = azurerm_user_assigned_identity.managed[each.key].principal_id
}

resource "azurerm_role_assignment" "managed_identity_key_vault_reader" {
  for_each = {
    for pair in local.managed_identity_namespace_pairs :
    "${pair.identity_key}|${pair.namespace}" => pair
    if contains(keys(azurerm_key_vault.config_kv), pair.namespace)
  }

  scope                = azurerm_key_vault.config_kv[each.value.namespace].id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.managed[each.value.identity_key].principal_id
}

resource "azurerm_role_assignment" "server_events_content_safety" {
  scope                = azurerm_cognitive_account.content_safety.id
  role_definition_name = "Cognitive Services User"
  principal_id         = azurerm_user_assigned_identity.managed["server_events"].principal_id
}

resource "azurerm_role_assignment" "managed_identity_shared_kv_reader" {
  for_each = {
    for key, identity in local.managed_identities :
    key => identity
    if identity.app_config_reader
  }

  scope                = azurerm_key_vault.shared.id
  role_definition_name = "Key Vault Secrets User"
  principal_id         = azurerm_user_assigned_identity.managed[each.key].principal_id
}

resource "azurerm_role_assignment" "repository_game_server_credentials" {
  scope                = azurerm_key_vault.game_server_credentials.id
  role_definition_name = "Key Vault Secrets Officer"
  principal_id         = azurerm_user_assigned_identity.managed["repository"].principal_id
}

data "azurerm_role_definition" "cod4x_plugin_subscription_manager" {
  name  = "CoD4x Plugin Subscription Manager ${var.environment}"
  scope = azurerm_api_management.apim.id
}

resource "azurerm_role_assignment" "server_agent_cod4x_plugin_subscription_manager" {
  scope              = azurerm_api_management.apim.id
  role_definition_id = data.azurerm_role_definition.cod4x_plugin_subscription_manager.role_definition_resource_id
  principal_id       = azurerm_user_assigned_identity.managed["server_agent"].principal_id
}
