# Harness Terraform - Simplified

A clean, straightforward Terraform setup for managing Harness platform resources.

## Quick Start

```bash
# 1. Install OpenTofu or Terraform
brew install opentofu  # or: brew install terraform

# 2. Set your credentials
export HARNESS_ACCOUNT_ID="your-account-id"
export HARNESS_PLATFORM_API_KEY="your-api-key"

# 3. Configure your resources
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your settings

# 4. Deploy
tofu init
tofu plan
tofu apply
```

## What This Manages

- ✅ **User Groups** - Create and manage groups (no SSO required)
- ✅ **Roles** - Custom roles with specific permissions
- ✅ **Resource Groups** - Control access to specific resources
- ✅ **Role Bindings** - Connect groups to roles and resource groups
- ✅ **Environments** - Create environments (dev, staging, prod, etc.)
- ✅ **Organizations** - Create and manage orgs
- ✅ **Projects** - Create projects within orgs

## Configuration

All configuration is in `terraform.tfvars`. No YAML files, no complex merging.

### Example: Create Groups

```hcl
user_groups = {
  platform_admins = {
    name        = "Platform Admins"
    description = "Full account administrators"
    role_bindings = [
      {
        role           = "_account_admin"
        resource_group = "_all_account_level_resources"
      }
    ]
  }
  
  developers = {
    name        = "Developers"
    description = "Development team"
    role_bindings = [
      {
        role           = "developer"  # References custom role
        resource_group = "_all_resources_including_child_scopes"
      }
    ]
  }
}
```

### Example: Create Custom Roles

```hcl
custom_roles = {
  developer = {
    name = "Developer"
    permissions = [
      "core_pipeline_view",
      "core_pipeline_execute",
      "core_environment_view",
      "core_service_view"
    ]
  }
}
```

### Example: Reference Existing Groups

```hcl
existing_groups = {
  my_sso_group = {
    identifier = "existing_group_id"
    role_bindings = [
      {
        role           = "_organization_admin"
        resource_group = "_all_resources_including_child_scopes"
      }
    ]
  }
}
```

## Project Structure

```
.
├── main.tf                    # Provider configuration
├── variables.tf               # Input variables
├── terraform.tfvars.example   # Example configuration
├── terraform.tfvars          # Your configuration (gitignored)
├── groups.tf                 # User groups
├── roles.tf                  # Custom roles
├── resource_groups.tf        # Resource groups
├── environments.tf           # Environments
├── organizations.tf          # Organizations
└── projects.tf               # Projects
```

## Features

- **Simple**: Direct Terraform, no YAML conversion layer
- **Flexible**: Use Terraform variables and loops
- **Validated**: Permissions validated against Harness API at plan time
- **Safe**: Existing groups handled via data sources
- **Clear**: Easy to read and understand

## Remote State (Optional)

To use remote state with S3:

```hcl
# backend.tf
terraform {
  backend "s3" {
    bucket = "my-terraform-state"
    key    = "harness/terraform.tfstate"
    region = "us-east-1"
  }
}
```

## License

MIT
