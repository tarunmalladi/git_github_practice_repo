data "azurerm_client_config" "current" {}

resource "random_id" "resource_suffix" {
  byte_length = 4
}

locals {
  storage_account_name = coalesce(
    var.storage_account_name,
    "gitgithubsa${random_id.resource_suffix.hex}"
  )
  key_vault_name = coalesce(
    var.key_vault_name,
    "git-github-kv-${random_id.resource_suffix.hex}"
  )
}
