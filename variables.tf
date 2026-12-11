variable "aws_region" { type = string, default = "ap-south-1" }
variable "cluster_name" { type = string, default = "portfolio-eks" }
variable "kubernetes_version" { type = string, default = "1.30" }
variable "vpc_id" { type = string }
variable "subnet_ids" { type = list(string) }
