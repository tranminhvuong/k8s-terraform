# Terragrunt Infra Template

## Structure
```
envs/
  root.hcl                # root Terragrunt config (state, provider)
  common.auto.tfvars      # shared vars (optional)
  dev|staging|production/
    terragrunt.hcl        # per-env root
    network/
      vpc/terragrunt.hcl  # VPC stack
    platform/
      k8s/terragrunt.hcl  # optional placeholder
      helm/terragrunt.hcl # optional placeholder
modules/
  network/vpc             # VPC wrapper module
```

## Usage
```bash
# Install tools
brew install terragrunt terraform pre-commit tflint tfsec
pre-commit install && pre-commit run -a

# Plan/apply entire environment
cd envs/dev
terragrunt plan --all
terragrunt apply --all

# Plan just network
cd envs/dev/network
terragrunt plan --all
```
