output "keyvault_id" {
    value = azurerm_key_vault.dsvault.id
}

output "keyvault_uri" {
    value = azurerm_key_vault.dsvault.vault_uri
}