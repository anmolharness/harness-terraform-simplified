variable "harness_platform_url" {
  type        = string
  description = "Harness Platform URL"
  default     = "https://app.harness.io/gateway"
}

variable "harness_account_id" {
  type        = string
  description = "Harness Account ID"
}

variable "harness_api_key" {
  type        = string
  description = "Harness Platform API Key"
  sensitive   = true
}

variable "tags" {
  type        = map(string)
  description = "Additional tags to apply to all resources"
  default     = {}
}

variable "custom_roles" {
  type = map(object({
    name        = string
    description = optional(string, "Managed by Terraform")
    permissions = list(string)
  }))
  description = "Custom roles to create at account level"
  default     = {}
}

variable "resource_groups" {
  type = map(object({
    name                  = string
    description           = optional(string, "Managed by Terraform")
    include_child_scopes  = optional(bool, true)
    include_all_resources = optional(bool, false)
    resource_filters = optional(list(object({
      type        = string
      identifiers = optional(list(string))
      filters = optional(list(object({
        name   = string
        values = list(string)
      })))
    })), [])
  }))
  description = "Resource groups to create"
  default     = {}
}

variable "user_groups" {
  type = map(object({
    name        = string
    description = optional(string, "Managed by Terraform")
    tags        = optional(map(string), {})
    role_bindings = optional(list(object({
      role           = string
      resource_group = string
    })), [])
  }))
  description = "User groups to create (non-SSO)"
  default     = {}
}

variable "existing_groups" {
  type = map(object({
    identifier = string
    role_bindings = optional(list(object({
      role           = string
      resource_group = string
    })), [])
  }))
  description = "Existing groups to assign role bindings to (e.g., SSO-synced groups)"
  default     = {}
}

variable "environments" {
  type = map(object({
    name        = string
    description = optional(string, "Managed by Terraform")
    type        = string # "PreProduction" or "Production"
    tags        = optional(map(string), {})
  }))
  description = "Environments to create at account level"
  default     = {}
}

variable "organizations" {
  type = map(object({
    name        = string
    description = optional(string, "Managed by Terraform")
    tags        = optional(map(string), {})
  }))
  description = "Organizations to create"
  default     = {}
}

variable "projects" {
  type = map(object({
    name        = string
    org_id      = string
    description = optional(string, "Managed by Terraform")
    tags        = optional(map(string), {})
  }))
  description = "Projects to create"
  default     = {}
}
