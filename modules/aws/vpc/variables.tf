variable "cidr_block" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.10.0.0/16"
}

variable "aws_region" {
  description = "AWS region to deploy the VPC"
  type        = string
  default     = "ap-southeast-1"
}

variable "name" {
  description = "Name tag for the VPC"
  type        = string
  default     = "demo-vpc"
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

variable "flow_logs_log_group_name" {
  description = "Optional CWL log group name; default derives from VPC name"
  type        = string
  default     = null
}
