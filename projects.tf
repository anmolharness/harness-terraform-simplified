# Projects
resource "harness_platform_project" "this" {
  for_each = var.projects

  identifier  = each.key
  name        = each.value.name
  org_id      = each.value.org_id
  description = each.value.description
  tags        = concat([for k, v in each.value.tags : "${k}:${v}"], local.common_tags_list)

  depends_on = [harness_platform_organization.this]
}
