variable "subscription_id" {
  description = "Azure subscription ID. Uses the Azure CLI or ARM_SUBSCRIPTION_ID when omitted."
  type        = string
  default     = null
}

variable "tenant_id" {
  description = "Microsoft Entra tenant ID. Uses the Azure CLI or ARM_TENANT_ID when omitted."
  type        = string
  default     = null
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "East US"
}

variable "resource_group_name" {
  description = "Name of the resource group."
  type        = string
  default     = "git-github-rg"
}

variable "vnet_name" {
  description = "Name of the virtual network."
  type        = string
  default     = "git-github-vnet"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network."
  type        = list(string)
  default     = ["10.0.0.0/16"]
}

variable "subnet_name" {
  description = "Name of the subnet."
  type        = string
  default     = "git-github-snet"
}

variable "subnet_address_prefixes" {
  description = "Address prefixes for the subnet."
  type        = list(string)
  default     = ["10.0.1.0/24"]
}

variable "storage_account_name" {
  description = "Optional globally unique storage account name. A unique name is generated when omitted."
  type        = string
  default     = null
}

variable "key_vault_name" {
  description = "Optional globally unique Key Vault name. A unique name is generated when omitted."
  type        = string
  default     = null
}

variable "tags" {
  description = "Tags applied to resources that support tags."
  type        = map(string)
  default = {
    environment = "practice"
    managed_by  = "terraform"
  }
}
