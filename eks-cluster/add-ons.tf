resource "aws_eks_addon" "coredns" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "coredns"
  addon_version = "v1.12.3-eksbuild.1"

  depends_on = [aws_eks_cluster.this]
}

resource "aws_eks_addon" "kube_proxy" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "kube-proxy"
  addon_version = "v1.34.0-eksbuild.2"

  depends_on = [aws_eks_cluster.this]
}

resource "aws_eks_addon" "vpc_cni" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "vpc-cni"
  addon_version = "v1.20.4-eksbuild.2"

  depends_on = [aws_eks_cluster.this]
}

resource "aws_eks_addon" "pod_identity" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "eks-pod-identity-agent"
  addon_version = "v1.3.10-eksbuild.2"

  depends_on = [aws_eks_cluster.this]
}

resource "aws_eks_addon" "metrics_server" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "metrics-server"
  addon_version = "v0.8.1-eksbuild.1"

  depends_on = [aws_eks_cluster.this]
}

resource "aws_eks_addon" "external_dns" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "external-dns"
  addon_version = "v0.20.0-eksbuild.3"

  depends_on = [aws_eks_cluster.this]
}

resource "aws_eks_addon" "node_monitoring" {
  cluster_name  = aws_eks_cluster.this.name
  addon_name    = "eks-node-monitoring-agent"
  addon_version = "v1.5.1-eksbuild.1"

  depends_on = [aws_eks_cluster.this]
}
