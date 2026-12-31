variable "resource_group_name" {
  description = "Existing Azure resource group"
  type        = string
}

variable "location" {
  description = "Approved Azure region"
  type        = string
}

variable "vm_name" {
  description = "Name of the ParcelPoint VM"
  type        = string
}

variable "vm_size" {
  description = "Approved Azure VM size"
  type        = string
}

variable "admin_username" {
  description = "Linux VM administrator username"
  type        = string
  default     = "parceladmin"
}

variable "ssh_public_key" {
  description = "Approved SSH public key"
  type        = string
}

variable "allowed_ssh_cidrs" {
  description = "Approved SSH source IP ranges"
  type        = list(string)
}

variable "managed_identity_id" {
  description = "Existing user-assigned managed identity resource ID"
  type        = string
}

variable "vnet_address_space" {
  description = "Virtual network address space"
  type        = list(string)
  default     = ["10.20.0.0/16"]
}

variable "subnet_address_prefix" {
  description = "Subnet address prefix"
  type        = list(string)
  default     = ["10.20.1.0/24"]
}

variable "tags" {
  description = "Azure resource tags"
  type        = map(string)

  default = {
    project     = "ParcelPoint"
    team        = "Shamini"
    environment = "training"
  }
}
