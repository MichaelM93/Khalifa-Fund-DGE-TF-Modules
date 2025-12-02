
variable "azure_firewall" {
  type = map(object({
    name                                   = string
    resource_group_name                    = string
    location                               = string
    sku_name                               = string
    virtual_network_name                   = string
    azure_firewall_subnet_cidr            = list(string)
    azure_firewall_Management_subnet_cidr = list(string)
    zones                                  = list(string)
  }))
}
