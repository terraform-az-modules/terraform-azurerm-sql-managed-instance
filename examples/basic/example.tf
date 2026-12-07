provider "azurerm" {
  features {}
  subscription_id = "000000-11111-1223-XXX-XXXXXXXXXXXX"
}

##-----------------------------------------------------------------------------
## SQL Managed Instance module call.
## Placeholder IDs: replace with your own resource group, subnets, key vault and private DNS zone.
##-----------------------------------------------------------------------------
module "sql_instance" {
  source               = "../../"
  name                 = "core"
  environment          = "dev"
  label_order          = ["name", "environment", "location"]
  resource_group_name  = "rg-core-dev"
  location             = "centralindia"
  subnet_id            = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.Network/virtualNetworks/vnet-core-dev/subnets/sqlmi-subnet"
  endpoint_subnet_id   = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.Network/virtualNetworks/vnet-core-dev/subnets/subnet1"
  key_vault_id         = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.KeyVault/vaults/kv-core-dev"
  private_dns_zone_ids = "/subscriptions/000000-11111-1223-XXX-XXXXXXXXXXXX/resourceGroups/rg-core-dev/providers/Microsoft.Network/privateDnsZones/privatelink.database.windows.net"
}
