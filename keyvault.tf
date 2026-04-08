data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "kv" {
  name                        = var.keyvault_name
  location                    = azurerm_resource_group.rg.location
  resource_group_name         = azurerm_resource_group.rg.name
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  sku_name                    = "standard"
  purge_protection_enabled    = false
  soft_delete_retention_days  = 7

  # RBAC-based access (default in modern tenants)
  enable_rbac_authorization = true
}

resource "azurerm_key_vault_secret" "webapp_apikey" {
  name         = "WebAppApiKey"
  value        = "b3f4c8e2-9d7a-4c3a-8f1b-2e7d9a6c4f55"
  key_vault_id = azurerm_key_vault.kv.id
}
