#!/bin/bash
# Validation script to check prerequisites and configuration

set -e

BOLD='\033[1m'
GREEN='\033[0;32m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${BOLD}Harness Terraform Validation${NC}\n"

# Check if tofu or terraform is installed
echo -n "Checking for OpenTofu/Terraform... "
if command -v tofu &> /dev/null; then
    TF_CMD="tofu"
    VERSION=$(tofu version | head -n1)
    echo -e "${GREEN}✓${NC} Found: $VERSION"
elif command -v terraform &> /dev/null; then
    TF_CMD="terraform"
    VERSION=$(terraform version | head -n1)
    echo -e "${GREEN}✓${NC} Found: $VERSION"
else
    echo -e "${RED}✗${NC} Not found"
    echo -e "${YELLOW}Install OpenTofu: https://opentofu.org/docs/intro/install/${NC}"
    echo -e "${YELLOW}Or Terraform: https://developer.hashicorp.com/terraform/install${NC}"
    exit 1
fi

# Check if terraform.tfvars exists
echo -n "Checking for terraform.tfvars... "
if [ -f "terraform.tfvars" ]; then
    echo -e "${GREEN}✓${NC} Found"
else
    echo -e "${RED}✗${NC} Not found"
    echo -e "${YELLOW}Run: cp terraform.tfvars.example terraform.tfvars${NC}"
    exit 1
fi

# Check if HARNESS_PLATFORM_API_KEY is set
echo -n "Checking HARNESS_PLATFORM_API_KEY... "
if [ -n "$HARNESS_PLATFORM_API_KEY" ]; then
    echo -e "${GREEN}✓${NC} Set (${#HARNESS_PLATFORM_API_KEY} characters)"
else
    echo -e "${RED}✗${NC} Not set"
    echo -e "${YELLOW}Run: export HARNESS_PLATFORM_API_KEY='your-api-key'${NC}"
    exit 1
fi

# Check if harness_account_id is set in tfvars
echo -n "Checking harness_account_id in terraform.tfvars... "
if grep -q 'harness_account_id.*=.*".*"' terraform.tfvars 2>/dev/null; then
    ACCOUNT_ID=$(grep 'harness_account_id' terraform.tfvars | cut -d'"' -f2)
    if [ "$ACCOUNT_ID" = "your-account-id-here" ]; then
        echo -e "${RED}✗${NC} Still using example value"
        echo -e "${YELLOW}Edit terraform.tfvars and set your actual account ID${NC}"
        exit 1
    else
        echo -e "${GREEN}✓${NC} Set to: $ACCOUNT_ID"
    fi
else
    echo -e "${RED}✗${NC} Not found or invalid format"
    echo -e "${YELLOW}Add to terraform.tfvars: harness_account_id = \"your-account-id\"${NC}"
    exit 1
fi

# Check Terraform formatting
echo -n "Checking Terraform formatting... "
if $TF_CMD fmt -check -recursive . &> /dev/null; then
    echo -e "${GREEN}✓${NC} All files formatted"
else
    echo -e "${YELLOW}!${NC} Some files need formatting"
    echo -e "${YELLOW}Run: $TF_CMD fmt -recursive .${NC}"
fi

# Validate Terraform configuration
echo -n "Validating Terraform configuration... "
if [ -d ".terraform" ]; then
    if $TF_CMD validate &> /dev/null; then
        echo -e "${GREEN}✓${NC} Configuration valid"
    else
        echo -e "${RED}✗${NC} Validation failed"
        $TF_CMD validate
        exit 1
    fi
else
    echo -e "${YELLOW}!${NC} Not initialized yet"
    echo -e "${YELLOW}Run: $TF_CMD init${NC}"
fi

echo -e "\n${GREEN}${BOLD}✓ All checks passed!${NC}"
echo -e "\nNext steps:"
echo -e "  1. ${BOLD}$TF_CMD init${NC}   - Initialize Terraform"
echo -e "  2. ${BOLD}$TF_CMD plan${NC}   - Preview changes"
echo -e "  3. ${BOLD}$TF_CMD apply${NC}  - Apply changes"
