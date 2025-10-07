output "eks_cluster_sg_id" {
  description = "EKS cluster security group ID"
  value       = aws_security_group.eks_cluster.id
}

output "eks_nodes_sg_id" {
  description = "EKS nodes security group ID"
  value       = aws_security_group.eks_nodes.id
}

output "bastion_sg_id" {
  description = "Bastion host security group ID"
  value       = var.create_bastion_sg ? aws_security_group.bastion[0].id : null
}

output "rds_sg_id" {
  description = "RDS security group ID"
  value       = var.create_rds_sg ? aws_security_group.rds[0].id : null
}

output "alb_sg_id" {
  description = "ALB security group ID"
  value       = var.create_alb_sg ? aws_security_group.alb[0].id : null
}
