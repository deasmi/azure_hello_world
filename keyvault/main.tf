terraform {

  # We need Azure and cloudflare
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.25"
    }
  }
  required_version = ">= 1.0"
}

# Set the subscription we want to work on
provider "azurerm" {
  subscription_id = var.azure_subscription_id
  features {}
}


# Top level resource group
resource "azurerm_resource_group" "vaultrg" {
  name     = "dsvaultrg"
  location = "uksouth"
}

data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "dsvault" {
    name                        = "dskeyvaultoasis"
    location                   = "UK South"
    resource_group_name         = azurerm_resource_group.vaultrg.name
    enabled_for_disk_encryption = true
    tenant_id                   = data.azurerm_client_config.current.tenant_id
    sku_name                    = "standard"
    access_policy {
        tenant_id = data.azurerm_client_config.current.tenant_id
        object_id = data.azurerm_client_config.current.object_id

        key_permissions = [
        "Get","Update","Create","List"
        ]

        secret_permissions = [
        "Get","Set","List"
        ]

        storage_permissions = [
        "Get","Set","List"
        ]
    }
}

resource "azurerm_key_vault_secret" "cftoken" {
  name = "cftoken"
  value = var.cftoken
  key_vault_id = azurerm_key_vault.dsvault.id
}
 