# GitHub Setup Guide

Quick guide to push this to GitHub.

## Prerequisites

- Git installed
- GitHub account
- GitHub CLI (`gh`) installed (optional but recommended)

## Option 1: Using GitHub CLI (Recommended)

```bash
cd /Users/anmolpandey/work/harness-terraform-simplified

# Configure git user (if not already set)
git config user.email "anmol.pandey@harness.io"
git config user.name "Anmol Pandey"

# Initial commit
git add .
git commit -m "Initial commit: Simplified Harness Terraform

- Clean, straightforward Terraform without YAML abstraction
- Direct variable-based configuration
- Support for groups, roles, resource groups, environments, orgs, projects
- Permission validation at plan time
- Comprehensive examples in terraform.tfvars.example
- Quick start guide for easy onboarding"

# Login to GitHub (if needed)
gh auth login

# Create repo and push
gh repo create harness-terraform-simplified \
  --public \
  --source=. \
  --description="Simplified Terraform setup for managing Harness platform resources" \
  --remote=origin

# Push
git push -u origin main
```

## Option 2: Manual Setup

```bash
cd /Users/anmolpandey/work/harness-terraform-simplified

# Configure git user (if not already set)
git config user.email "anmol.pandey@harness.io"
git config user.name "Anmol Pandey"

# Initial commit
git add .
git commit -m "Initial commit: Simplified Harness Terraform"

# Create repo on GitHub.com manually, then:
git remote add origin https://github.com/YOUR-USERNAME/harness-terraform-simplified.git
git branch -M main
git push -u origin main
```

## After Pushing

### Update README (Optional)

Add badges to the top of README.md:

```markdown
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Terraform](https://img.shields.io/badge/terraform-%235835CC.svg?style=flat&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![OpenTofu](https://img.shields.io/badge/OpenTofu-%23FFDA18.svg?style=flat&logo=opentofu&logoColor=black)](https://opentofu.org/)
```

### Enable GitHub Pages (Optional)

If you want to host documentation:

1. Go to repo Settings → Pages
2. Select "Deploy from a branch"
3. Select `main` branch, `/` (root)
4. Save

### Add Topics

Add these topics to your repo for discoverability:
- `terraform`
- `opentofu`
- `harness`
- `infrastructure-as-code`
- `iac`
- `devops`
- `platform-engineering`

### Create First Release

```bash
# Tag the initial release
git tag -a v1.0.0 -m "Initial release"
git push origin v1.0.0

# Or using GitHub CLI
gh release create v1.0.0 --title "v1.0.0 - Initial Release" --notes "
## Features
- User groups management
- Custom roles with permission validation
- Resource groups
- Environments
- Organizations and projects
- Comprehensive examples and documentation

## Quick Start
See [QUICKSTART.md](QUICKSTART.md) for setup instructions.
"
```

### Set up Branch Protection (Recommended)

1. Go to Settings → Branches
2. Add rule for `main` branch
3. Enable:
   - ✅ Require pull request reviews before merging
   - ✅ Require status checks to pass before merging
   - ✅ Require conversation resolution before merging

### Add GitHub Actions (Optional)

Create `.github/workflows/terraform.yml`:

```yaml
name: Terraform Validation

on:
  pull_request:
    branches: [main]
  push:
    branches: [main]

jobs:
  validate:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - uses: opentofu/setup-opentofu@v1
        with:
          tofu_version: latest
      
      - name: Format Check
        run: tofu fmt -check -recursive
      
      - name: Init
        run: tofu init -backend=false
      
      - name: Validate
        run: tofu validate
```

## Repo Settings

### Description
```
Simplified Terraform setup for managing Harness platform resources - no YAML, no Docker, just clean HCL
```

### Website
Leave blank or add your documentation URL

### Topics
```
terraform, opentofu, harness, infrastructure-as-code, iac, devops, platform-engineering
```

## Share It

Once published, share:

```markdown
🚀 Just published a simplified Terraform setup for Harness!

- No YAML abstraction layer
- No Docker/Makefile complexity
- Just clean, direct Terraform

Check it out: https://github.com/YOUR-USERNAME/harness-terraform-simplified

Features:
✅ User groups & RBAC
✅ Custom roles with validation
✅ Environments & projects
✅ 5-minute quickstart

Feedback welcome!
```

## Common Issues

### Git User Not Configured
```bash
git config --global user.email "your.email@example.com"
git config --global user.name "Your Name"
```

### Permission Denied (SSH)
Use HTTPS instead, or set up SSH keys:
https://docs.github.com/en/authentication/connecting-to-github-with-ssh

### Already Exists
If repo name is taken, use:
- `harness-terraform`
- `terraform-harness-simplified`
- `harness-iac`
- `harness-platform-terraform`

## Done!

Your simplified Terraform repo is now on GitHub and ready to use! 🎉
