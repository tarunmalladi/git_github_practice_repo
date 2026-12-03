output "resource_group_name" {
  description = "The created resource group name."
  value       = azurerm_resource_group.this.name
}

output "vnet_name" {
  description = "The created virtual network name."
  value       = azurerm_virtual_network.this.name
}

output "subnet_name" {
  description = "The created subnet name."
  value       = azurerm_subnet.this.name
}

output "network_security_group_name" {
  description = "The network security group associated with the subnet."
  value       = azurerm_network_security_group.this.name
}

output "storage_account_name" {
  description = "The created storage account name."
  value       = azurerm_storage_account.this.name
}

output "key_vault_name" {
  description = "The created Key Vault name."
  value       = azurerm_key_vault.this.name
}
