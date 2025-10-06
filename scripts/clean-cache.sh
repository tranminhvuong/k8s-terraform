#!/bin/bash
# Clean all Terraform and Terragrunt cache files

echo "🧹 Cleaning Terraform and Terragrunt cache..."

# Remove .terragrunt-cache directories
find . -name ".terragrunt-cache" -type d -exec rm -rf {} + 2>/dev/null || true

# Remove .terraform directories
find . -name ".terraform" -type d -exec rm -rf {} + 2>/dev/null || true

# Remove .terraform.lock.hcl files
find . -name ".terraform.lock.hcl" -type f -delete 2>/dev/null || true

echo "✅ Cache cleaned successfully!"

# Optional: Run tfsec on modules after cleaning
if [ "$1" = "--tfsec" ]; then
    echo "🔍 Running tfsec on modules..."
    tfsec modules/
fi
