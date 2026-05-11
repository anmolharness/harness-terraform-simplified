# Contributing

Thanks for your interest in contributing!

## Development Setup

```bash
# Install OpenTofu or Terraform
brew install opentofu

# Clone the repo
git clone <your-repo-url>
cd harness-terraform-simplified

# Set up your environment
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your test account details

# Initialize
tofu init
```

## Making Changes

1. **Create a branch** - `git checkout -b feature/your-feature`
2. **Make your changes** - Edit the .tf files
3. **Format code** - `tofu fmt -recursive`
4. **Validate** - `tofu validate`
5. **Test** - `tofu plan` against a test Harness account
6. **Commit** - Use clear commit messages
7. **Submit PR** - Push and create a pull request

## Code Style

- Use `tofu fmt` to format all files
- Add comments for complex logic
- Use descriptive variable names
- Follow existing patterns in the codebase

## Testing

Before submitting a PR:

```bash
# Format all files
tofu fmt -recursive

# Validate syntax
tofu validate

# Run plan against test account
tofu plan
```

## Pull Request Process

1. Update README.md if you add new features
2. Update terraform.tfvars.example with new variables
3. Ensure your PR description explains what and why
4. Wait for review and address feedback

## Questions?

Open an issue or discussion on GitHub!
