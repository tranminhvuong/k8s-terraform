variable "name_prefix" {
  description = "Prefix for resource names"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where security groups will be created"
  type        = string
}

variable "vpc_cidr_block" {
  description = "VPC CIDR block"
  type        = string
}

variable "create_bastion_sg" {
  description = "Create bastion host security group"
  type        = bool
  default     = false
}

variable "create_rds_sg" {
  description = "Create RDS security group"
  type        = bool
  default     = false
}

variable "create_alb_sg" {
  description = "Create ALB security group"
  type        = bool
  default     = false
}

variable "bastion_allowed_cidr_blocks" {
  description = "List of CIDR blocks allowed to SSH to bastion"
  type        = list(string)
  default     = []
}

variable "rds_port" {
  description = "RDS database port"
  type        = number
  default     = 3306
}

variable "tags" {
  description = "Additional tags for resources"
  type        = map(string)
  default     = {}
}
