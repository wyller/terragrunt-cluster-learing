locals {
    region       = "us-east-1"
    aws_profile  = "wyller.queiroz@opus-software.com.br"
    project_name = "iac-eks-with-modulo-wyller"
    }

remote_state {
    backend = "s3"

    config = {
        bucket         = "${local.project_name}-tfstate"
        key            = "${path_relative_to_include()}/terraform.tfstate"
        region         = local.region
        encrypt        = true
        dynamodb_table = "terraform-lock-wyller"
    }
}

generate "provider" {
    path      = "provider.tf"
    if_exists = "overwrite"
    contents  = <<EOF
        provider "aws" {
        region  = "${local.region}"
        profile = "${local.aws_profile}"
        }
    EOF
}
