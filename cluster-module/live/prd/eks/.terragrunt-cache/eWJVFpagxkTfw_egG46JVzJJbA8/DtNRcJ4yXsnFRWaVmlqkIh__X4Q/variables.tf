variable "project_name" {
  description = "Nome base do projeto"
  type        = string
  default     = "iac-eks-with-modulo-wyller"
}

variable "region" {
  description = "Região da AWS"
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "Perfil AWS do ~/.aws/credentials"
  type        = string
  default     = "wyller.queiroz@opus-software.com.br"
}

variable "cluster_name" {
  description = "Nome do cluster EKS"
  default     = "wyller-eks"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "private_subnets" {
  type    = list(string)
  default = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "public_subnets" {
  type    = list(string)
  default = ["10.0.3.0/24", "10.0.4.0/24"]
}

variable "node_group_instance_types" {
  type    = list(string)
  default = ["t3.medium"]
}
