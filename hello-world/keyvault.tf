data "azurerm_key_vault" "dskeyvaultoasis" {
  name                = "dskeyvaultoasis"
  resource_group_name = "dsvaultrg"
}

data "azurerm_key_vault_secret" "cftoken" {
  name      = "cftoken"
  key_vault_id = data.azurerm_key_vault.dskeyvaultoasis.id
}