output "user_groups" {
  description = "Created user groups"
  value = {
    for k, v in harness_platform_usergroup.this : k => {
      id         = v.id
      identifier = v.identifier
      name       = v.name
    }
  }
}

output "custom_roles" {
  description = "Created custom roles"
  value = {
    for k, v in harness_platform_roles.custom : k => {
      id         = v.id
      identifier = v.identifier
      name       = v.name
    }
  }
}

output "resource_groups" {
  description = "Created resource groups"
  value = {
    for k, v in harness_platform_resource_group.this : k => {
      id         = v.id
      identifier = v.identifier
      name       = v.name
    }
  }
}

output "organizations" {
  description = "Created organizations"
  value = {
    for k, v in harness_platform_organization.this : k => {
      id         = v.id
      identifier = v.identifier
      name       = v.name
    }
  }
}

output "projects" {
  description = "Created projects"
  value = {
    for k, v in harness_platform_project.this : k => {
      id         = v.id
      identifier = v.identifier
      name       = v.name
      org_id     = v.org_id
    }
  }
}
