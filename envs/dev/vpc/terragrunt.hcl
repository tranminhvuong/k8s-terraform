include {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "../../../modules/aws/vpc"
}

inputs = {
  cidr_block = "10.0.0.0/16"
}
