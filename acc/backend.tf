terraform {
  backend "azurerm" {
    resource_group_name  = "dhina-remote-state"
    storage_account_name = "dhinastoragereomtestate"
    container_name       = "dhinastoagecontainer"
    key                  = "dev-terraform.tfstate"
  }
}
