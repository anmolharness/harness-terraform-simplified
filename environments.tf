# Environments (Account Level)
resource "harness_platform_environment" "this" {
  for_each = var.environments

  identifier = each.key
  name       = each.value.name
  type       = each.value.type # "PreProduction" or "Production"

  tags = concat([for k, v in each.value.tags : "${k}:${v}"], local.common_tags_list)
}
