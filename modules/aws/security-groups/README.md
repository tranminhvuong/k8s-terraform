# Security Groups Module

Centralized security groups management for all AWS resources.

## Overview

This module creates and manages all security groups in a centralized way, making it easier to:
- Maintain consistent security policies
- Manage cross-group communication rules
- Apply security best practices
- Audit and review security configurations

## Security Groups Created

### 1. EKS Cluster Security Group
- **Purpose**: EKS control plane communication
- **Ingress**: HTTPS from VPC CIDR
- **Egress**: All traffic to VPC CIDR

### 2. EKS Nodes Security Group
- **Purpose**: EKS worker nodes
- **Ingress**: Communication from cluster and between nodes
- **Egress**: HTTPS/DNS to internet, all traffic to VPC

### 3. Bastion Host Security Group (Optional)
- **Purpose**: Bastion host access
- **Ingress**: SSH from allowed IPs
- **Egress**: HTTPS/HTTP/DNS to internet, SSH to VPC

### 4. RDS Security Group (Optional)
- **Purpose**: Database access
- **Ingress**: MySQL/PostgreSQL from EKS nodes and bastion
- **Egress**: None

### 5. ALB Security Group (Optional)
- **Purpose**: Application Load Balancer
- **Ingress**: HTTP/HTTPS from internet
- **Egress**: HTTP/HTTPS to EKS nodes

## Usage

```hcl
module "security_groups" {
  source = "../../../modules/aws/security-groups"

  name_prefix    = "aicore-dev"
  vpc_id         = module.vpc.vpc_id
  vpc_cidr_block = "10.0.0.0/16"

  # Enable optional security groups
  create_bastion_sg = true
  create_rds_sg     = true
  create_alb_sg     = true

  # Bastion configuration
  bastion_allowed_cidr_blocks = ["203.0.113.0/24"]

  # RDS configuration
  rds_port = 3306

  tags = {
    Environment = "dev"
    Project     = "aicore"
  }
}
```

## Security Best Practices

1. **Principle of Least Privilege** - Only necessary ports and protocols
2. **Source Restrictions** - Specific CIDR blocks instead of 0.0.0.0/0
3. **Cross-Group References** - Use security group IDs for internal communication
4. **Egress Controls** - Explicit egress rules instead of allow-all
5. **Tagging** - Consistent tagging for audit and management

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name_prefix | Prefix for resource names | `string` | n/a | yes |
| vpc_id | VPC ID | `string` | n/a | yes |
| vpc_cidr_block | VPC CIDR block | `string` | n/a | yes |
| create_bastion_sg | Create bastion security group | `bool` | `false` | no |
| create_rds_sg | Create RDS security group | `bool` | `false` | no |
| create_alb_sg | Create ALB security group | `bool` | `false` | no |
| bastion_allowed_cidr_blocks | Allowed CIDR blocks for bastion SSH | `list(string)` | `[]` | no |
| rds_port | RDS database port | `number` | `3306` | no |

## Outputs

| Name | Description |
|------|-------------|
| eks_cluster_sg_id | EKS cluster security group ID |
| eks_nodes_sg_id | EKS nodes security group ID |
| bastion_sg_id | Bastion security group ID |
| rds_sg_id | RDS security group ID |
| alb_sg_id | ALB security group ID |
