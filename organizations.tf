# Organizations
resource "harness_platform_organization" "this" {
  for_each = var.organizations

  identifier  = each.key
  name        = each.value.name
  description = each.value.description
  tags        = concat([for k, v in each.value.tags : "${k}:${v}"], local.common_tags_list)
}
