variable "region" {
  default = "us-east-1"
}

variable "cluster_name" {
  default = "tekbay-cluster"
}

variable "cluster_role_arn" {
  description = "Existing EKS cluster IAM role"
}

variable "vpc_id" {
  description = "Existing VPC ID"
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_group_id" {
  description = "Existing security group"
}
