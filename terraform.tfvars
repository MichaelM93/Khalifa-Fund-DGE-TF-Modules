azure_firewall = {
  my-firewall = {
    name                                   = "firewall1"
    resource_group_name                    = "azurefirewallRGDG1202"
    location                               = "UAENORTH"
    sku_name                               = "Standard"
    virtual_network_name                   = "AzFw-Vnet"
    azure_firewall_subnet_cidr            = ["10.10.0.0/26"]
    azure_firewall_Management_subnet_cidr = ["10.10.0.64/26"]
    zones                                  = ["1", "2", "3"]
  }
}

