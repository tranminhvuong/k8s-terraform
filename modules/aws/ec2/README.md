# Bastion Host Module

Secure bastion host module for accessing private resources in AWS VPC.

## Security Features

- **Encrypted EBS volumes** - All storage encrypted at rest
- **IMDSv2 enforced** - Instance metadata service v2 required
- **SSM Session Manager** - Secure shell access without SSH keys
- **Security group restrictions** - Limited ingress/egress rules
- **CloudWatch monitoring** - Comprehensive logging and metrics
- **Auto Scaling Group** - High availability and auto-recovery
- **SSH hardening** - Disabled root login and password authentication
- **Automatic updates** - Security patches applied automatically

## Usage

```hcl
module "bastion" {
  source = "../../../modules/aws/bastion"

  name_prefix        = "aicore-dev"
  vpc_id             = module.vpc.vpc_id
  vpc_cidr_block     = "10.0.0.0/16"
  public_subnet_ids  = module.vpc.public_subnet_ids
  key_name           = "my-key-pair"

  # Security settings
  allowed_cidr_blocks = ["203.0.113.0/24"]  # Your office IP

  # Optional features
  enable_high_availability = true
  enable_session_logging   = true

  tags = {
    Environment = "dev"
    Project     = "aicore"
  }
}
```

## Access Methods

### 1. SSH (Traditional)
```bash
ssh -i ~/.ssh/my-key.pem ec2-user@<bastion-public-ip>
```

### 2. SSM Session Manager (Recommended)
```bash
aws ssm start-session --target <instance-id>
```

### 3. SSH through SSM (Port Forwarding)
```bash
aws ssm start-session --target <instance-id> \
  --document-name AWS-StartSSHSession \
  --parameters 'portNumber=22'
```

## Security Best Practices

1. **Restrict source IPs** - Only allow known IP ranges
2. **Use SSM Session Manager** - Avoid direct SSH when possible
3. **Enable session logging** - Monitor all access
4. **Regular key rotation** - Rotate SSH keys periodically
5. **Monitor CloudWatch logs** - Review access patterns

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| name_prefix | Prefix for resource names | `string` | n/a | yes |
| vpc_id | VPC ID | `string` | n/a | yes |
| vpc_cidr_block | VPC CIDR block | `string` | n/a | yes |
| public_subnet_ids | Public subnet IDs | `list(string)` | n/a | yes |
| key_name | EC2 Key Pair name | `string` | n/a | yes |
| allowed_cidr_blocks | Allowed CIDR blocks for SSH | `list(string)` | `[]` | no |
| instance_type | EC2 instance type | `string` | `"t3.micro"` | no |
| enable_high_availability | Enable HA with ASG | `bool` | `false` | no |

## Outputs

| Name | Description |
|------|-------------|
| security_group_id | Security group ID |
| iam_role_arn | IAM role ARN |
| launch_template_id | Launch template ID |
| autoscaling_group_name | ASG name |
