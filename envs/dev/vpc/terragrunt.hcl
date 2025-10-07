include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/aws/vpc"
}

inputs = {
  cidr_block = "10.0.0.0/16"
  tags = {
    Project = "aicore"
    Env     = "dev"
    Module  = "vpc"
  }

  name_prefix     = "aicore-dev"
  public_subnets  = ["10.0.0.0/20", "10.0.16.0/20"]
  private_subnets = ["10.0.48.0/20", "10.0.64.0/20"]
  public_azs      = ["ap-southeast-1a", "ap-southeast-1c"]
  private_azs     = ["ap-southeast-1a", "ap-southeast-1c"]
}
