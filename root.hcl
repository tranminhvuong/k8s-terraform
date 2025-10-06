locals {
  project_name = "demo-infra"
  region       = "ap-southeast-1"
  state_bucket = "aicore-infra-v1-tfstate"
  lock_table   = "aicore-infra-v1-tflocks"
}

# Remote state backend configuration (S3 + DynamoDB)
remote_state {
  backend = "s3"

  config = {
    bucket         = local.state_bucket
    key            = "${path_relative_to_include()}/terraform.tfstate"
    region         = local.region
    encrypt        = true
    dynamodb_table = local.lock_table
  }
}

# Common provider configuration
inputs = {
  aws_region = local.region
}
