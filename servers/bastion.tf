# This will not be used if SKU=Developer
resource "azurerm_subnet" "bastion" {
  name                 = "AzureBastionSubnet"
  resource_group_name  = azurerm_resource_group.dsserverrg.name
  virtual_network_name = azurerm_virtual_network.main.name
  address_prefixes     = ["10.0.4.0/24"]
}

# Create Public IP for Azure Bastion
resource "azurerm_public_ip" "bastion_pip" {
  name                = "bastion-pip"
  location            = azurerm_resource_group.dsserverrg.location
  resource_group_name = azurerm_resource_group.dsserverrg.name
  allocation_method   = "Static"
  sku                 = "Standard"
}


# Create Azure Bastion Host
resource "azurerm_bastion_host" "bastion" {
  name                = "example-bastion"
  location              = azurerm_resource_group.dsserverrg.location
  resource_group_name   = azurerm_resource_group.dsserverrg.name
  sku = "Basic"
  # Comment out below line if SKU==Developer
  # virtual_network_id    = azurerm_virtual_network.main.id


# If SKU = Developer this should be commented
  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.bastion.id
    public_ip_address_id = azurerm_public_ip.bastion_pip.id
  }
}

 