resource "aws_eks_cluster" "this" {
  name     = var.cluster_name
  role_arn = var.cluster_role_arn
  version  = "1.34"

  access_config {
    authentication_mode = "API_AND_CONFIG_MAP"
  }

  vpc_config {
    vpc_id                   = var.vpc_id
    subnet_ids               = var.subnet_ids
    security_group_ids       = [var.security_group_id]
    endpoint_public_access   = true
    endpoint_private_access  = true
    public_access_cidrs      = ["0.0.0.0/0"]
  }

  kubernetes_network_config {
    ip_family = "ipv4"
  }

  enabled_cluster_log_types = []
}
