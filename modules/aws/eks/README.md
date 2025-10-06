# EKS Module

This module creates an Amazon EKS cluster using native AWS resources instead of the terraform-aws-modules/eks module for better control and transparency.

## Architecture

The module creates the following resources:

### Core EKS Resources
- `aws_eks_cluster` - EKS control plane
- `aws_eks_node_group` - Managed worker nodes
- `aws_eks_addon` - Core addons (CoreDNS, kube-proxy, VPC CNI)

### Security
- `aws_kms_key` - KMS key for secrets encryption
- `aws_security_group` - Security groups for cluster and nodes
- Security group rules for proper communication

### IAM
- `aws_iam_role` - IAM roles for cluster and node groups
- Policy attachments for required AWS managed policies

## Features

- Native AWS resources for full control
- EKS cluster with configurable Kubernetes version
- Managed node groups with auto-scaling
- KMS encryption for secrets
- Configurable logging
- Proper security group configuration
- Essential EKS addons

## Usage

```hcl
module "eks" {
  source = "../../../modules/aws/eks"

  cluster_name        = "my-cluster"
  vpc_id              = "vpc-12345678"
  private_subnet_ids  = ["subnet-12345678", "subnet-87654321"]
  vpc_cidr_block      = "10.0.0.0/16"
  kubernetes_version  = "1.31"

  # Node group configuration
  node_min_size       = 1
  node_max_size       = 3
  node_desired_size   = 2
  node_instance_types = ["t3.large"]
  node_ami_type       = "AL2023_x86_64"

  tags = {
    Environment = "dev"
    Project     = "my-project"
  }
}
```

## Files Structure

- `main.tf` - Core EKS cluster, node group, IAM roles, and addons
- `security-groups.tf` - Security groups and rules
- `variables.tf` - Input variables
- `outputs.tf` - Output values

## Benefits of Native Resources

1. **Transparency** - Clear visibility of all created resources
2. **Control** - Fine-grained control over each resource
3. **Debugging** - Easier to troubleshoot issues
4. **Customization** - Easy to modify specific resource configurations
5. **No Module Dependencies** - Reduced external dependencies

## Requirements

| Name | Version |
|------|---------|
| terraform | >= 1.5.0 |
| aws | >= 5.0 |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| cluster_name | Name of EKS cluster | `string` | n/a | yes |
| vpc_id | VPC ID where EKS cluster will be deployed | `string` | n/a | yes |
| private_subnet_ids | List of private subnet IDs | `list(string)` | n/a | yes |
| vpc_cidr_block | VPC CIDR block | `string` | n/a | yes |
| kubernetes_version | Kubernetes version | `string` | `"1.31"` | no |
| node_min_size | Minimum number of nodes | `number` | `1` | no |
| node_max_size | Maximum number of nodes | `number` | `3` | no |
| node_desired_size | Desired number of nodes | `number` | `2` | no |
| node_instance_types | List of instance types | `list(string)` | `["t3.large"]` | no |
| node_ami_type | AMI type for nodes | `string` | `"AL2023_x86_64"` | no |

## Outputs

| Name | Description |
|------|-------------|
| cluster_id | EKS cluster ID |
| cluster_endpoint | EKS cluster endpoint |
| cluster_arn | EKS cluster ARN |
| cluster_name | EKS cluster name |
| cluster_security_group_id | EKS cluster security group ID |
| node_group_arn | EKS node group ARN |
| cluster_version | EKS cluster Kubernetes version |
