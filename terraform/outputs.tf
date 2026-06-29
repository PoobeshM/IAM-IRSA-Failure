output "cluster_name" {

  description = "EKS Cluster Name"

  value = module.eks.cluster_name

}

output "cluster_endpoint" {

  description = "EKS Cluster Endpoint"

  value = module.eks.cluster_endpoint

}

output "cluster_oidc_issuer_url" {

  description = "OIDC Issuer URL"

  value = module.eks.cluster_oidc_issuer_url

}

output "vpc_id" {

  description = "VPC ID"

  value = module.vpc.vpc_id

}

output "private_subnets" {

  description = "Private Subnet IDs"

  value = module.vpc.private_subnets

}

output "public_subnets" {

  description = "Public Subnet IDs"

  value = module.vpc.public_subnets

}