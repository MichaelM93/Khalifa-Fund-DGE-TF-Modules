resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location
}

resource "azurerm_virtual_network" "azfw_vnet" {
  name                = var.virtual_network_name
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  address_space       = ["10.10.0.0/24"]
}

resource "azurerm_subnet" "subnet" {
  name                 = "AzureFirewallSubnet"
  resource_group_name  = azurerm_resource_group.rg.name 
  virtual_network_name = azurerm_virtual_network.azfw_vnet.name
  address_prefixes     = var.azure_firewall_subnet_cidr
}

resource "azurerm_subnet" "subnet1" {
  name                 = "AzureFirewallManagementSubnet"
  resource_group_name  = azurerm_resource_group.rg.name
  virtual_network_name = azurerm_virtual_network.azfw_vnet.name
  address_prefixes     = var.azure_firewall_Management_subnet_cidr
}

resource "azurerm_public_ip" "public_ip" {
  name                = "${var.name}-PublicIP"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"
  zones               = var.zones
}

resource "azurerm_firewall" "firewall" {
  name                = var.name
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
  sku_tier            = var.sku
  sku_name            = "AZFW_VNet"
  #firewall_policy_id  = var.firewall_policy_id
  zones               = var.zones

  ip_configuration {
    name                 = "configuration"
    subnet_id            = azurerm_subnet.subnet.id
    #public_ip_address_id = azurerm_public_ip.public_ip.id
  }

  
# Management NIC (required PIP when enabled)
  management_ip_configuration {
    name                 = "managementconfiguration"
    subnet_id            = azurerm_subnet.subnet1.id 
    public_ip_address_id = azurerm_public_ip.public_ip.id
  }

}