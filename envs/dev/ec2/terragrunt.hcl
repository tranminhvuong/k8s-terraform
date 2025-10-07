include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/aws/ec2"
}

dependency "vpc" {
  config_path                   = "../vpc"
  mock_outputs_merge_with_state = true
  mock_outputs_allowed_terraform_commands = [
    "init",
    "validate",
    "plan",
  ]
  mock_outputs = {
    vpc_id            = "vpc-12345678"
    vpc_cidr_block    = "10.0.0.0/16"
    public_subnet_ids = ["subnet-12345678", "subnet-87654321"]
  }
}

dependency "security_groups" {
  config_path = "../security-groups"
  mock_outputs = {
    bastion_sg_id = "sg-12345678"
  }
}

inputs = {
  name_prefix       = "aicore-dev"
  public_subnet_ids = dependency.vpc.outputs.public_subnet_ids

  # Security group from security-groups module
  security_group_id = dependency.security_groups.outputs.bastion_sg_id

  # IMPORTANT: Create this key pair in AWS Console first
  key_name = "aicore-bastion-key"

  instance_type = "t3.micro"

  tags = {
    Env     = "dev"
    Project = "aicore"
    Module  = "ec2"
  }
}
