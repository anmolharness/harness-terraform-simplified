# Resource Groups
resource "harness_platform_resource_group" "this" {
  for_each = var.resource_groups

  identifier           = each.key
  name                 = each.value.name
  description          = each.value.description
  account_id           = var.harness_account_id
  allowed_scope_levels = ["account"]
  tags                 = local.common_tags_list

  included_scopes {
    filter     = each.value.include_child_scopes ? "INCLUDING_CHILD_SCOPES" : "EXCLUDING_CHILD_SCOPES"
    account_id = var.harness_account_id
  }

  resource_filter {
    include_all_resources = each.value.include_all_resources

    dynamic "resources" {
      for_each = each.value.resource_filters
      content {
        resource_type = resources.value.type
        identifiers   = resources.value.identifiers

        dynamic "attribute_filter" {
          for_each = lookup(resources.value, "filters", [])
          content {
            attribute_name   = attribute_filter.value.name
            attribute_values = attribute_filter.value.values
          }
        }
      }
    }
  }
}
