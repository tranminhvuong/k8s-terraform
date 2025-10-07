include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/aws/security-groups"
}

dependency "vpc" {
  config_path = "../vpc"
  mock_outputs = {
    vpc_id         = "vpc-12345678"
    vpc_cidr_block = "10.0.0.0/16"
  }
}

inputs = {
  name_prefix    = "aicore-dev"
  vpc_id         = dependency.vpc.outputs.vpc_id
  vpc_cidr_block = dependency.vpc.outputs.vpc_cidr_block

  # Enable security groups as needed
  create_bastion_sg = true
  create_rds_sg     = false
  create_alb_sg     = false

  # Bastion configuration
  bastion_allowed_cidr_blocks = ["0.0.0.0/0"] # CHANGE THIS!

  # RDS configuration
  rds_port = 3306

  tags = {
    Env     = "dev"
    Project = "aicore"
    Module  = "security-groups"
  }
}
