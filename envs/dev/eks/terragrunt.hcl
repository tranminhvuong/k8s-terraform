include {
  path = find_in_parent_folders("root.hcl")
}

dependency "vpc" {
  config_path = "../vpc"
  mock_outputs = {
    vpc_id             = "vpc-12345678"
    private_subnet_ids = ["subnet-12345678", "subnet-87654321"]
    vpc_cidr_block     = "10.0.0.0/16"
  }
}

dependency "security_groups" {
  config_path = "../security-groups"
  mock_outputs = {
    eks_cluster_sg_id = "sg-12345678"
    eks_nodes_sg_id   = "sg-87654321"
  }
}

terraform {
  source = "../../../modules/aws/eks"
}

inputs = {
  cluster_name       = "aicore-dev-eks-cluster"
  kubernetes_version = "1.34"
  private_subnet_ids = dependency.vpc.outputs.private_subnet_ids

  # Security groups from security-groups module
  cluster_security_group_id = dependency.security_groups.outputs.eks_cluster_sg_id
  nodes_security_group_id   = dependency.security_groups.outputs.eks_nodes_sg_id

  tags = {
    Project = "aicore"
    Env     = "dev"
    Module  = "eks"
  }
}
