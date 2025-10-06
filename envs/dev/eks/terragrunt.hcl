include {
  path = find_in_parent_folders("root.hcl")
}
dependency "vpc" {
  config_path = "../vpc"
}

terraform {
  source = "../../../modules/aws/eks"
}

inputs = {
  tags = {
    Project = "aicore"
    Env     = "dev"
  }
  cluster_name       = "aicore-dev-eks-cluster"
  kubernetes_version = "1.33"
  vpc_id             = dependency.vpc.outputs.vpc_id
  private_subnet_ids = dependency.vpc.outputs.private_subnet_ids
  vpc_cidr_block     = dependency.vpc.outputs.vpc_cidr_block
}
