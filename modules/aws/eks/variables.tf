variable "cluster_name" {
  description = "Name of EKS cluster (project-env-eks-cluster)"
  type        = string
}

variable "private_subnet_ids" {
  description = "A list of private subnet IDs for the EKS cluster"
  type        = list(string)
}

variable "cluster_endpoint_public_access" {
  description = "Whether the Amazon EKS public API server endpoint is enabled"
  type        = bool
  default     = false
}

variable "cluster_endpoint_private_access" {
  description = "Whether the Amazon EKS private API server endpoint is enabled"
  type        = bool
  default     = true
}

variable "cluster_enabled_log_types" {
  description = "List of the desired control plane logging to enable"
  type        = list(string)
  default     = ["api", "audit", "authenticator", "controllerManager", "scheduler"]
}

variable "node_min_size" {
  description = "Minimum number of nodes for the managed node group"
  type        = number
  default     = 1
}

variable "node_max_size" {
  description = "Maximum number of nodes for the managed node group"
  type        = number
  default     = 21
}

variable "node_desired_size" {
  description = "Desired number of nodes for the managed node group"
  type        = number
  default     = 2
}

variable "node_disk_size" {
  description = "Disk size for the managed node group"
  type        = number
  default     = 200
}

variable "node_instance_types" {
  description = "List of instance types for the managed node group"
  type        = list(string)
  default     = ["t3.large"]
}

variable "node_capacity_type" {
  description = "Capacity type for the managed node group (ON_DEMAND or SPOT)"
  type        = string
  default     = "ON_DEMAND"
}

variable "node_ami_type" {
  description = "AMI type for the managed node group (AL2_x86_64, AL2_ARM_64, AL2023_x86_64, AL2023_ARM_64, BOTTLEROCKET_x86_64, ... )"
  type        = string
  default     = "AL2023_x86_64_STANDARD"
}

variable "node_labels" {
  description = "Labels to apply to the nodes in the managed node group"
  type        = map(string)
  default     = {}
}

variable "kubernetes_version" {
  description = "Kubernetes version for EKS"
  type        = string
  default     = "1.31"
}

variable "tags" {
  description = "Additional tags for EKS resources"
  type        = map(string)
  default     = {}
}

variable "cluster_security_group_id" {
  description = "Security group ID for EKS cluster"
  type        = string
}
