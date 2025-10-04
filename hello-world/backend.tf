terraform {
  backend "azurerm" {
    resource_group_name  = "dsterrarg"
    storage_account_name = "dstfstate13305"
    container_name       = "tfstate"
    key                  = "terraform.tfstate"
  }
}
