output "resource_group_id" {
  value = azurerm_resource_group.rg.id
}

output "resource_group_location" {
  value = azurerm_resource_group.rg.location
}

output "hello_app_url" {
  value = "https://${azurerm_linux_web_app.hello.default_hostname}"
  description = "The URL of the Hello World application"
}
