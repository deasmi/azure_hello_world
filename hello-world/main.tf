terraform {

  # We need Azure and cloudflare
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.25"
    }
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 5"
    }
  }
  required_version = ">= 1.0"
}

# Set the subscription we want to work on
provider "azurerm" {
  subscription_id = var.azure_subscription_id
  features {}
}

provider "cloudflare" {
# Uncomment to use prompt for CF TOKEN
# Prompt user for API token for Cloudflare, will be moved to secret management later
#  api_token = var.cloudflare_api_token

# Comment to use prompt for CF TOKEN
  api_token = "${data.azurerm_key_vault_secret.cftoken.value}"
}

# Top level resource group
resource "azurerm_resource_group" "rg" {
  name     = "dstestapp"
  location = "uksouth"
}

# App Service Plan (Linux)
resource "azurerm_service_plan" "app_plan" {
  name                = "ds-app-service-plan"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  os_type             = "Linux"
  sku_name            = "B1"  # Basic tier
}

# Hello World Web App
resource "azurerm_linux_web_app" "hello" {
  name                = "ds-hello-world-app"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
  service_plan_id     = azurerm_service_plan.app_plan.id

  # Tetris game
  site_config {
    application_stack {
      docker_image_name = "lrakai/tetris"
      docker_registry_url = "https://index.docker.io"
      docker_registry_username = "deasmi"
      docker_registry_password = "YNZ7YDpLzlEwel4AIR"
    }
  }

  app_settings = {
    "WEBSITES_ENABLE_APP_SERVICE_STORAGE" = "false"
  }

  logs {
    http_logs {
      file_system {
        retention_in_days = 7
        retention_in_mb   = 35
      }
    }
  }
}

# Need to tell Azure we'll be accessing the container on a custom domain
# auth record must be created first hence dependency
resource "azurerm_app_service_custom_hostname_binding" "hello" {
  hostname              = "hello.tmpdns.org.uk"
  app_service_name      = azurerm_linux_web_app.hello.name
  resource_group_name   = azurerm_resource_group.rg.name
  depends_on            = [cloudflare_dns_record.auth]
}

# Put the auth record in place, value comes from the created app
resource "cloudflare_dns_record" "auth" {
   name        = "asuid.hello"
   type        = "TXT"
   ttl         = 60
   content      = "${azurerm_linux_web_app.hello.custom_domain_verification_id}"
   zone_id    = "8646af9016f2e72ca52fa4919f6d70da"
}

# Finally setup a CNAME proxy to the app from hello.tmpdns.org.uk
resource "cloudflare_dns_record" "hello" {
    name       = "hello"
    ttl        = 1 # Must be 1 for proxy
    type       = "CNAME"
    zone_id    = "8646af9016f2e72ca52fa4919f6d70da"
    proxied    = true
    content    = "${azurerm_linux_web_app.hello.default_hostname}"
}
