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
resource "azurerm_resource_group" "dsserverrg" {
  name     = "dsserverrg"
  location = "uksouth"
}

data "azurerm_client_config" "current" {}


resource "azurerm_network_interface" "main" {
  name                = "${var.prefix}-nic"
  location            = azurerm_resource_group.dsserverrg.location
  resource_group_name = azurerm_resource_group.dsserverrg.name

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = azurerm_subnet.internal.id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_virtual_machine" "main" {
  name                  = "${var.prefix}-vm"
  location              = azurerm_resource_group.dsserverrg.location
  resource_group_name   = azurerm_resource_group.dsserverrg.name
  network_interface_ids = [azurerm_network_interface.main.id]
  vm_size               = "Standard_DS1_v2"

  # Uncomment this line to delete the OS disk automatically when deleting the VM
  # delete_os_disk_on_termination = true

  # Uncomment this line to delete the data disks automatically when deleting the VM
  # delete_data_disks_on_termination = true

  storage_image_reference {
    publisher = "Debian"
    offer     = "debian-12"
    sku       = "12"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = "testadmin"
    admin_password = "Password1234!"
  }
  
  os_profile_linux_config {
        disable_password_authentication = true
        ssh_keys {
            key_data = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICAIx+kxCc8bEMux4LErGimYJ9IgQC+fgZoGhd2DyVhE deasmi@zap.london.zelotus.com" # Public key
            path = "/home/testadmin/.ssh/authorized_keys"
        }
  }

 tags = {
    environment = "staging"
  }
}



