module "vpc" {

  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"

  name = var.vpc_name
  cidr = var.vpc_cidr

  azs = var.availability_zones

  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets

  enable_nat_gateway = true
  single_nat_gateway = true

  enable_dns_hostnames = true
  enable_dns_support   = true

  public_subnet_tags = {
    "kubernetes.io/role/elb" = "1"
  }

  private_subnet_tags = {
    "kubernetes.io/role/internal-elb" = "1"
  }

  tags = {
    Terraform  = "true"
    Environment = "Lab"
    Project     = "Exercise2"
  }

}
module "eks" {

  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.37"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version

  cluster_endpoint_public_access = true

  enable_irsa = true

  vpc_id = module.vpc.vpc_id

  subnet_ids = module.vpc.private_subnets

  eks_managed_node_group_defaults = {

    ami_type       = "AL2023_x86_64_STANDARD"

    instance_types = [var.node_instance_type]

  }

  eks_managed_node_groups = {

    default = {

      min_size     = var.min_nodes
      max_size     = var.max_nodes
      desired_size = var.desired_nodes

      instance_types = [var.node_instance_type]

      capacity_type = "ON_DEMAND"

      disk_size = 20

      labels = {

        role = "worker"

      }

    }

  }

  tags = {

    Environment = "Lab"
    Terraform   = "true"
    Project     = "Exercise2"

  }

}