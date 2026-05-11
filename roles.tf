# Custom Roles
resource "harness_platform_roles" "custom" {
  for_each = var.custom_roles

  identifier           = each.key
  name                 = each.value.name
  description          = each.value.description
  allowed_scope_levels = ["account"]
  permissions          = each.value.permissions
  tags                 = local.common_tags_list

  lifecycle {
    precondition {
      condition = alltrue([
        for permission in each.value.permissions :
        contains(local.valid_account_permissions, permission)
      ])
      error_message = <<-EOT
        Invalid permissions found in role '${each.key}':
        ${join("\n", [
        for permission in each.value.permissions :
        permission if !contains(local.valid_account_permissions, permission)
      ])}

        Valid permissions list: https://apidocs.harness.io/tag/Permissions#operation/getPermissionList
      EOT
    }
  }
}
