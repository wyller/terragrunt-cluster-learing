include {
    path = find_in_parent_folders()
}

terraform {
    source = "../../../modules/eks-cluster"
}

inputs = {
  cluster_name              = "wyller-eks-dev"
  region                    = "us-east-1"
  aws_profile               = "wyller.queiroz@opus-software.com.br"
  vpc_cidr                  = "10.0.0.0/16"
public_subnets              = ["10.0.30.0/24", "10.0.40.0/24"]
private_subnets             = ["10.0.10.0/24", "10.0.20.0/24"]
  node_group_instance_types = ["t3.medium"]
}
