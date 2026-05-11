# Quick Start Guide

Get up and running in 5 minutes!

## Prerequisites

- [OpenTofu](https://opentofu.org/docs/intro/install/) or [Terraform](https://developer.hashicorp.com/terraform/install) installed
- Harness account with API key (Account Admin permissions)

## Step 1: Install OpenTofu/Terraform

**macOS:**
```bash
brew install opentofu
# or: brew install terraform
```

**Linux:**
```bash
# See: https://opentofu.org/docs/intro/install/
```

**Windows:**
```bash
# See: https://opentofu.org/docs/intro/install/
```

## Step 2: Get Your Harness Credentials

1. Log into Harness: https://app.harness.io
2. Go to **Account Settings** → **Account Resources** → **API Keys**
3. Create a new API key with **Account Admin** permissions
4. Copy your Account ID (in URL or Account Settings)

## Step 3: Configure

```bash
cd harness-terraform-simplified

# Copy example config
cp terraform.tfvars.example terraform.tfvars

# Edit with your account ID
# Set environment variable for API key
export HARNESS_PLATFORM_API_KEY="your-api-key-here"
```

Edit `terraform.tfvars`:
- Change `harness_account_id` to your actual account ID
- Customize groups, roles, environments as needed
- Remove/comment out resources you don't need

## Step 4: Deploy

```bash
# Initialize Terraform
tofu init

# Preview changes
tofu plan

# Apply changes
tofu apply
```

Type `yes` when prompted.

## Step 5: Add Users to Groups

After Terraform creates the groups:

1. Go to Harness UI → **Account Settings** → **Access Control** → **User Groups**
2. Click on a group (e.g., "Developers")
3. Click **+ User**
4. Add users by email

## What Was Created?

Run to see outputs:
```bash
tofu output
```

You should now have:
- ✅ Custom roles (Developer, Release Manager)
- ✅ Resource groups (Production, Non-Production)
- ✅ User groups (Platform Admins, Developers, etc.)
- ✅ Environments (Dev, Test, Staging, Prod)
- ✅ Organizations and Projects

## Next Steps

### Customize for Your Needs

Edit `terraform.tfvars` to:
- Add more groups
- Create custom roles with specific permissions
- Set up your org structure
- Add projects

Then run:
```bash
tofu plan
tofu apply
```

### Add Remote State (Production)

For team collaboration, use remote state:

```hcl
# Create backend.tf
terraform {
  backend "s3" {
    bucket = "my-terraform-state"
    key    = "harness/terraform.tfstate"
    region = "us-east-1"
  }
}
```

Then:
```bash
tofu init -migrate-state
```

### Integrate with CI/CD

Add to GitHub Actions, GitLab CI, or your CI/CD tool.

Example GitHub Actions:
```yaml
- uses: opentofu/setup-opentofu@v1
- run: tofu init
- run: tofu plan
- run: tofu apply -auto-approve
```

## Troubleshooting

### Invalid Permissions Error

If you get an error about invalid permissions:
- Check the permission name spelling
- Ensure it's valid for account scope
- See list: https://apidocs.harness.io/tag/Permissions#operation/getPermissionList

### Authentication Error

Make sure:
```bash
export HARNESS_ACCOUNT_ID="your-account-id"
export HARNESS_PLATFORM_API_KEY="your-api-key"
```

Or set them in `terraform.tfvars`:
```hcl
harness_account_id = "your-account-id"
harness_api_key    = "your-api-key"  # Not recommended - use env var
```

### Resource Already Exists

If a resource already exists:
- Import it: `tofu import harness_platform_usergroup.this.group_name <identifier>`
- Or remove it from config

## Need Help?

- Open an issue on GitHub
- Check Harness docs: https://developer.harness.io/
- Harness provider docs: https://registry.terraform.io/providers/harness/harness/latest/docs
