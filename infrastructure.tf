
module "firewall" {
  source   = "./modules/firewall"
  for_each = var.azure_firewall

  name                                   = each.value.name
  resource_group_name                    = each.value.resource_group_name
  location                               = each.value.location
  sku                                    = each.value.sku_name
  virtual_network_name                   = each.value.virtual_network_name
  azure_firewall_subnet_cidr            = each.value.azure_firewall_subnet_cidr
  azure_firewall_Management_subnet_cidr = each.value.azure_firewall_Management_subnet_cidr
  zones                                  = each.value.zones
}

