terraform {
  required_version = ">= 1.0"

  required_providers {
    harness = {
      source  = "harness/harness"
      version = ">= 0.31"
    }
  }
}

provider "harness" {
  endpoint         = var.harness_platform_url
  account_id       = var.harness_account_id
  platform_api_key = var.harness_api_key
}

# Fetch available permissions for validation
data "harness_platform_permissions" "current" {}

locals {
  # Common tags applied to all resources
  common_tags = merge(
    {
      managed_by = "terraform"
      repository = "harness-terraform-simplified"
    },
    var.tags
  )

  # Harness expects tags as "key:value" strings
  common_tags_list = [for k, v in local.common_tags : "${k}:${v}"]

  # Valid permission statuses
  permission_statuses = ["ACTIVE", "EXPERIMENTAL"]

  # Build list of valid account-level permissions
  valid_account_permissions = sort(compact(flatten([
    for permission in data.harness_platform_permissions.current.permissions : [
      permission.identifier
    ] if contains(local.permission_statuses, permission.status) && contains(permission.allowed_scope_levels, "account")
  ])))
}
