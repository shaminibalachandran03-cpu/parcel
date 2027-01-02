data "azurerm_resource_group" "team" {
  name = var.resource_group_name
}

resource "azurerm_virtual_network" "parcel_vnet" {
  name                = "${local.prefix}-vnet"
  address_space       = var.vnet_address_space
  location            = var.location
  resource_group_name = data.azurerm_resource_group.team.name
  tags                = local.tags
}

resource "azurerm_subnet" "parcel_subnet" {
  name                 = "${local.prefix}-subnet"
  resource_group_name  = data.azurerm_resource_group.team.name
  virtual_network_name = azurerm_virtual_network.parcel_vnet.name
  address_prefixes     = var.subnet_address_prefix
}

resource "azurerm_network_security_group" "parcel_nsg" {
  name                = "${local.prefix}-nsg"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.team.name
  tags                = local.tags
}

resource "azurerm_network_security_rule" "ssh" {
  name                        = "AllowApprovedSSH"
  priority                    = 100
  direction                   = "Inbound"
  access                      = "Allow"
  protocol                    = "Tcp"
  source_port_range           = "*"
  destination_port_range      = "22"
  source_address_prefixes     = var.allowed_ssh_cidrs
  destination_address_prefix  = "*"
  resource_group_name         = data.azurerm_resource_group.team.name
  network_security_group_name = azurerm_network_security_group.parcel_nsg.name
}

resource "azurerm_subnet_network_security_group_association" "parcel" {
  subnet_id                 = azurerm_subnet.parcel_subnet.id
  network_security_group_id = azurerm_network_security_group.parcel_nsg.id
}

resource "azurerm_public_ip" "parcel_ip" {
  name                = "${local.prefix}-public-ip"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.team.name
  allocation_method   = "Static"
  sku                 = "Standard"
  tags                = local.tags
}

resource "azurerm_network_interface" "parcel_nic" {
  name                = "${local.prefix}-nic"
  location            = var.location
  resource_group_name = data.azurerm_resource_group.team.name
  tags                = local.tags

  ip_configuration {
    name                          = "internal"
    subnet_id                     = azurerm_subnet.parcel_subnet.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.parcel_ip.id
  }
}

resource "azurerm_linux_virtual_machine" "parcel_vm" {
  lifecycle {
    ignore_changes = [custom_data]
  }

  name                = var.vm_name
  resource_group_name = data.azurerm_resource_group.team.name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username

  disable_password_authentication = true
  custom_data                     = base64encode(file("${path.module}/../scripts/cloud-init.yaml"))

  network_interface_ids = [
    azurerm_network_interface.parcel_nic.id
  ]

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    name                 = "${local.prefix}-osdisk"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  identity {
    type = "UserAssigned"

    identity_ids = [
      var.managed_identity_id
    ]
  }

  tags = local.tags
}

locals {
  prefix = "parcelpoint-${var.team}-${var.environment}"
  tags = {
    project     = "ParcelPoint"
    team        = var.team
    environment = var.environment
  }
}
