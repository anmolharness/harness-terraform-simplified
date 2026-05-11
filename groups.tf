# Data source for existing groups (e.g., SSO-synced)
data "harness_platform_usergroup" "existing" {
  for_each   = var.existing_groups
  identifier = each.value.identifier
}

# Create new user groups
resource "harness_platform_usergroup" "this" {
  for_each = var.user_groups

  identifier  = each.key
  name        = each.value.name
  description = each.value.description
  tags        = concat([for k, v in each.value.tags : "${k}:${v}"], local.common_tags_list)

  # Don't manage users - these should be added manually or via SSO
  user_emails = []

  lifecycle {
    # Ignore user membership changes made outside Terraform
    ignore_changes = [
      users,
      user_emails,
      linked_sso_id,
      linked_sso_display_name,
      linked_sso_type,
      notification_configs,
      sso_linked,
      sso_group_id,
      sso_group_name
    ]
  }
}

# Flatten role bindings for new groups
locals {
  new_group_bindings = flatten([
    for group_key, group in var.user_groups : [
      for idx, binding in group.role_bindings : {
        key            = "${group_key}_${binding.role}_${binding.resource_group}"
        group_id       = harness_platform_usergroup.this[group_key].id
        role           = binding.role
        resource_group = binding.resource_group
      }
    ]
  ])

  # Flatten role bindings for existing groups
  existing_group_bindings = flatten([
    for group_key, group in var.existing_groups : [
      for idx, binding in group.role_bindings : {
        key            = "${group_key}_${binding.role}_${binding.resource_group}"
        group_id       = data.harness_platform_usergroup.existing[group_key].id
        role           = binding.role
        resource_group = binding.resource_group
      }
    ]
  ])

  # Combine all bindings
  all_bindings = concat(local.new_group_bindings, local.existing_group_bindings)
}

# Role assignments for all groups
resource "harness_platform_role_assignments" "group_bindings" {
  for_each = { for binding in local.all_bindings : binding.key => binding }

  resource_group_identifier = each.value.resource_group
  role_identifier           = each.value.role

  principal {
    identifier = each.value.group_id
    type       = "USER_GROUP"
  }

  disabled = false
  managed  = false

  depends_on = [
    harness_platform_usergroup.this,
    harness_platform_roles.custom,
    harness_platform_resource_group.this
  ]
}
