variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.10.0.0/16"
}
variable "public_subnets" {
  description = "List of public subnet CIDR blocks"
  type        = list(string)
  default     = []
}
variable "private_subnets" {
  description = "List of private subnet CIDR blocks"
  type        = list(string)
  default     = []
}

variable "public_azs" {
  description = "List of availability zones for public subnets"
  type        = list(string)
}

variable "private_azs" {
  description = "List of availability zones for private subnets"
  type        = list(string)
}

variable "aws_region" {
  description = "AWS region to deploy the VPC"
  type        = string
  default     = "ap-southeast-1"
}

variable "name_prefix" {
  description = "prefix for resource names(project-env-)"
  type        = string
  default     = null
}

variable "tags" {
  description = "Additional tags to apply to the VPC"
  type        = map(string)
  default     = {}
}

# Flow Logs controls
variable "enable_flow_logs" {
  description = "Enable VPC Flow Logs"
  type        = bool
  default     = true
}

variable "flow_logs_traffic_type" {
  description = "Traffic to capture for VPC Flow Logs: ACCEPT, REJECT, or ALL"
  type        = string
  default     = "ALL"
}

variable "flow_logs_retention_days" {
  description = "CloudWatch Logs retention in days for VPC Flow Logs"
  type        = number
  default     = 30
}
