# Security Group Rules for cross-group communication

# Allow cluster to communicate with nodes
resource "aws_security_group_rule" "cluster_ingress_workstation_https" {
  description       = "Allow workstation to communicate with the cluster API Server"
  type              = "ingress"
  from_port         = 443
  to_port           = 443
  protocol          = "tcp"
  cidr_blocks       = [var.vpc_cidr_block]
  security_group_id = aws_security_group.eks_cluster.id
}

# Allow nodes to communicate with each other
resource "aws_security_group_rule" "nodes_internal" {
  description              = "Allow nodes to communicate with each other"
  type                     = "ingress"
  from_port                = 0
  to_port                  = 65535
  protocol                 = "-1"
  source_security_group_id = aws_security_group.eks_nodes.id
  security_group_id        = aws_security_group.eks_nodes.id
}

# Allow nodes to communicate with cluster API Server
resource "aws_security_group_rule" "nodes_cluster_inbound" {
  description              = "Allow worker Kubelets and pods to receive communication from the cluster control plane"
  type                     = "ingress"
  from_port                = 1025
  to_port                  = 65535
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.eks_cluster.id
  security_group_id        = aws_security_group.eks_nodes.id
}

# Allow cluster control plane to communicate with nodes
resource "aws_security_group_rule" "cluster_nodes_outbound" {
  description              = "Allow the cluster control plane to communicate with worker node kubelet and kube-proxy"
  type                     = "egress"
  from_port                = 1025
  to_port                  = 65535
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.eks_nodes.id
  security_group_id        = aws_security_group.eks_cluster.id
}

# Allow ALB to communicate with nodes (if ALB SG is created)
resource "aws_security_group_rule" "alb_to_nodes_http" {
  count = var.create_alb_sg ? 1 : 0

  description              = "Allow ALB to communicate with nodes on HTTP"
  type                     = "ingress"
  from_port                = 30000
  to_port                  = 32767
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.alb[0].id
  security_group_id        = aws_security_group.eks_nodes.id
}

# Allow nodes to communicate with ALB health checks
resource "aws_security_group_rule" "nodes_to_alb_health" {
  count = var.create_alb_sg ? 1 : 0

  description              = "Allow nodes to respond to ALB health checks"
  type                     = "ingress"
  from_port                = 10254
  to_port                  = 10254
  protocol                 = "tcp"
  source_security_group_id = aws_security_group.alb[0].id
  security_group_id        = aws_security_group.eks_nodes.id
}
