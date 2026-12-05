resource "azurerm_resource_group" "mainvg" {
  location = "eastus2"
  name     = var.rgname
  tags     = var.tags
}