resource "azurerm_resource_group" "greenrg" {
  location = "eastus"
  name     = "green-rg"
}

resource "azurerm_virtual_network" "green_vnet" {
  name = "green-vnet"
  location = azurerm_resource_group.greenrg.location
  resource_group_name = azurerm_resource_group.greenrg.name
  address_space = ["10.0.0.0/24"]
}

resource "azurerm_subnet" "green_subnet" {
  name = "green-subnet"
  resource_group_name = azurerm_resource_group.greenrg.name
  virtual_network_name = azurerm_virtual_network.green_vnet.name
  address_prefixes     = ["10.0.0.0/26"]
}

resource "azurerm_public_ip" "green_public_ip" {
  name = "green-pub-ip"
  location = azurerm_resource_group.greenrg.location
  resource_group_name = azurerm_resource_group.greenrg.name
  allocation_method   = "Static"
}

resource "azurerm_network_security_group" "green_nsg" {
  name = "green-nsg"
  location = azurerm_resource_group.greenrg.location
  resource_group_name = azurerm_resource_group.greenrg.name

  security_rule {
    name                       = "Allow-SSH-From-My-IP"
    priority                   = 100
    direction                  = "Inbound"
    access                     = "Allow"
    protocol                   = "Tcp"
    source_port_range          = "*"
    destination_port_range     = "22"
    source_address_prefix      = "*"
    destination_address_prefix = "*"
  }
}

resource "azurerm_network_interface" "green_nic" {
  name = "green-nic"
  location = azurerm_resource_group.greenrg.location
  resource_group_name  = azurerm_resource_group.greenrg.name

  ip_configuration {
    name = "green-ip-config"
    subnet_id = azurerm_subnet.green_subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.green_public_ip.id  
}
}

resource "azurerm_network_interface_security_group_association" "green_nic_nsg" {
  network_interface_id = azurerm_network_interface.green_nic.id
  network_security_group_id = azurerm_network_security_group.green_nsg.id
}

resource "azurerm_linux_virtual_machine" "green_vm" {
  name                            = "greenvm"
  resource_group_name             = azurerm_resource_group.greenrg.name
  location                        = azurerm_resource_group.greenrg.location
  size                            = "Standard_D2ds_v4"
  admin_username                  = "azureuser"
  admin_password                  = "P@$$w0rd1234!"
  disable_password_authentication = false
  network_interface_ids = [
    azurerm_network_interface.green_nic.id
  ]

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
}

 

