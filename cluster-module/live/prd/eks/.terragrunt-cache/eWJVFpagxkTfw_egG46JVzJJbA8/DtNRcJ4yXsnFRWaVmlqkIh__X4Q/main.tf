module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "5.1.1"

  name = "${var.cluster_name}-vpc"
  cidr = var.vpc_cidr

  azs             = ["${var.region}a", "${var.region}b"]
  public_subnets  = var.public_subnets       
  private_subnets = var.private_subnets

  enable_nat_gateway = false                 
  single_nat_gateway = false

  map_public_ip_on_launch = true            

  tags = {
    Name        = "${var.cluster_name}-vpc"
    Environment = "dev"
  }
}

module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "20.8.4"

  cluster_name    = var.cluster_name
  cluster_version = "1.32"

  subnet_ids = module.vpc.public_subnets
  vpc_id     = module.vpc.vpc_id
  enable_irsa = true

  create_cloudwatch_log_group = false
  cluster_endpoint_public_access = true

  eks_managed_node_groups = {
    default = {
      desired_size   = 2
      max_size       = 3
      min_size       = 1
      instance_types = var.node_group_instance_types

      iam_role_additional_policies = {
        eks_worker   = "arn:aws:iam::aws:policy/AmazonEKSWorkerNodePolicy"
        ecr_readonly = "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryReadOnly"
        eks_cni      = "arn:aws:iam::aws:policy/AmazonEKS_CNI_Policy"
      }
    }
  }

  access_entries = {
    eks_admin = {
      principal_arn = "arn:aws:iam::528258250762:user/wyller.queiroz@opus-software.com.br"

      policy_associations = {
        admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }

  tags = {
    Environment = "dev"
    Project     = "eks-cluster"
    Propety     = "wyller-opus"
  }
}
