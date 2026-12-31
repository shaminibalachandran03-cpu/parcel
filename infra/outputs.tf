output "resource_group_name" {
  description = "Existing resource group"
  value       = data.azurerm_resource_group.team.name
}

output "vm_name" {
  description = "ParcelPoint VM name"
  value       = azurerm_linux_virtual_machine.parcel_vm.name
}

output "vm_public_ip" {
  description = "ParcelPoint VM public IP"
  value       = azurerm_public_ip.parcel_ip.ip_address
}

output "vm_id" {
  description = "ParcelPoint VM resource ID"
  value       = azurerm_linux_virtual_machine.parcel_vm.id
}
