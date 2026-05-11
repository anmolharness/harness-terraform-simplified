# Old vs New: What Changed?

## The Problem with the Old Approach

### ❌ Overly Complex
- **Docker + Makefile wrapper** - Extra layers that hide what's happening
- **YAML → Terraform conversion** - Two languages doing one job
- **Template merging system** - Hard to trace which config wins
- **3 separate entrypoints** - Split state, confusing workflow

### ❌ Hard to Debug
```
User edits YAML → Gets processed by locals → Converted to maps → Looped into resources
```
When something breaks, which layer failed?

### ❌ Non-Standard Workflow
```bash
# Old way - What is this doing?
make deploy PROJECT_DIR=harness-platform-setup TEMPLATE_DIR=templates
```

Most Terraform users don't use Make or Docker.

## The New Approach

### ✅ Simple & Direct
- **Pure Terraform** - No abstraction layers
- **Standard variables** - Plain HCL, no YAML parsing
- **Single state** - One entrypoint, one state file
- **Normal workflow** - `tofu init`, `tofu plan`, `tofu apply`

### ✅ Easy to Debug
```
terraform.tfvars → variables.tf → resource blocks
```
Clear path from input to output.

### ✅ Standard Workflow
```bash
# New way - Clear and familiar
tofu init
tofu plan
tofu apply
```

## Side-by-Side Comparison

### Creating a User Group

**Old (YAML + Terraform):**
```yaml
# File: harness-platform-setup/templates/groups/Developers.yaml
name: "Developers"
tags:
  purpose: development
role_bindings:
  - role: Developer
    resource_group: _all_resources_including_child_scopes
```

Then processed by:
```hcl
locals {
  groups_files_path = "${local.source_directory}/groups"
  group_files = fileset("${local.groups_files_path}/", "*.yaml")
  all_groups = flatten([
    for group_file in local.group_files : [
      merge(
        yamldecode(file("${local.groups_files_path}/${group_file}")),
        {
          identifier = replace(replace(replace(group_file, ".yaml", ""), " ", "_"), "-", "_")
          # ... more processing
        }
      )
    ]
  ])
}
```

**New (Direct Terraform):**
```hcl
# File: terraform.tfvars
user_groups = {
  developers = {
    name = "Developers"
    tags = {
      purpose = "development"
    }
    role_bindings = [
      {
        role           = "Developer"
        resource_group = "_all_resources_including_child_scopes"
      }
    ]
  }
}
```

Clean, direct, no intermediate processing.

### Running a Deployment

**Old:**
```bash
cd harness-platform-setup/
export DOCKER_IMAGE=ghcr.io/opentofu/opentofu
export PROJECT_DIR=${PWD}
export TERRAFORM_TFVARS=terraform.tfvars
make init
make plan
make apply
```

**New:**
```bash
cd harness-terraform-simplified/
tofu init
tofu plan
tofu apply
```

### File Structure

**Old:**
```
hsf-custom-harness-template-library/
├── Makefile                              # Complex build system
├── mise.toml                             # Tool versioning
├── harness-platform-setup/               # Account scope
│   ├── templates/                        # Default configs
│   │   ├── groups/
│   │   │   └── *.yaml
│   │   ├── roles/
│   │   │   └── *.yaml
│   │   └── ...
│   ├── harness_groups.tf                 # Reads YAML
│   ├── harness_roles.tf
│   └── locals.tf                         # YAML processing logic
├── harness-organization/                 # Org scope
│   └── (similar structure)
├── harness-project/                      # Project scope
│   └── (similar structure)
└── platform-configs/                     # Override configs
    └── organizations/
        └── <org-name>/
            ├── config.yaml
            ├── groups/
            └── projects/
```

**New:**
```
harness-terraform-simplified/
├── README.md                    # Clear documentation
├── QUICKSTART.md               # Get started fast
├── main.tf                     # Provider + data sources
├── variables.tf                # All inputs
├── terraform.tfvars.example    # Example configuration
├── groups.tf                   # User groups
├── roles.tf                    # Custom roles
├── resource_groups.tf          # Resource groups
├── environments.tf             # Environments
├── organizations.tf            # Organizations
├── projects.tf                 # Projects
└── outputs.tf                  # Outputs
```

## What We Kept (The Good Parts)

✅ **Permission validation** - Still validates against Harness API at plan time
✅ **Proper looping** - Same for_each patterns for multiple resources
✅ **Tag handling** - Still converts maps to Harness's "key:value" format
✅ **Existing group support** - Data sources for SSO-synced groups
✅ **Lifecycle ignores** - Prevents Terraform from managing SSO fields

## What We Improved

✅ **Removed Docker dependency** - Use local Terraform/OpenTofu
✅ **Removed Makefile complexity** - Standard Terraform commands
✅ **Removed YAML layer** - Direct HCL configuration
✅ **Single entrypoint** - One state file, simpler workflow
✅ **Better error messages** - Clearer precondition failures
✅ **Easier customization** - Edit one file, not multiple directories

## Migration Path

### Don't Migrate - Use for New Accounts

This simplified version is best for **new Harness accounts** or **fresh starts**.

### For Existing Deployments

If you're already using the old repo:

1. **Export existing state**: `terraform state pull > old-state.json`
2. **Map resources** to new identifiers
3. **Import** into new structure: `tofu import ...`
4. **Or just keep using the old repo** - it works, just harder to maintain

## When to Use Which?

### Use New (Simplified) If:
- ✅ Starting fresh
- ✅ Want standard Terraform workflow
- ✅ Prefer HCL over YAML
- ✅ Single team managing one account
- ✅ Want to understand what's happening

### Use Old (Complex) If:
- ⚠️ Already deployed and working
- ⚠️ Need separate account/org/project state files
- ⚠️ Really prefer YAML configuration
- ⚠️ Need the template merging feature
- ⚠️ Already invested in that structure

## Bottom Line

**Old repo:** Feature-rich but over-engineered for most use cases.
**New repo:** Does the same job with 80% less complexity.

Both are valid Terraform. New one is just... simpler.
