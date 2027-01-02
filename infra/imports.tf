import {
  to = azurerm_linux_virtual_machine.parcel_vm
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Compute/virtualMachines/parcelpoint-shamini-training-vm"
}
import {
  to = azurerm_network_interface.parcel_nic
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/networkInterfaces/parcelpoint-shamini-training-nic"
}
import {
  to = azurerm_network_security_group.parcel_nsg
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/networkSecurityGroups/parcelpoint-shamini-training-nsg"
}
import {
  to = azurerm_network_security_rule.ssh
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/networkSecurityGroups/parcelpoint-shamini-training-nsg/securityRules/AllowApprovedSSH"
}
import {
  to = azurerm_public_ip.parcel_ip
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/publicIPAddresses/parcelpoint-shamini-training-public-ip"
}
import {
  to = azurerm_subnet.parcel_subnet
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/virtualNetworks/parcelpoint-shamini-training-vnet/subnets/parcelpoint-shamini-training-subnet"
}
import {
  to = azurerm_subnet_network_security_group_association.parcel
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/virtualNetworks/parcelpoint-shamini-training-vnet/subnets/parcelpoint-shamini-training-subnet"
}
import {
  to = azurerm_virtual_network.parcel_vnet
  id = "/subscriptions/44d80e79-9051-4a78-b819-ed7e1db15997/resourceGroups/RG-Birlasoft22/providers/Microsoft.Network/virtualNetworks/parcelpoint-shamini-training-vnet"
}
