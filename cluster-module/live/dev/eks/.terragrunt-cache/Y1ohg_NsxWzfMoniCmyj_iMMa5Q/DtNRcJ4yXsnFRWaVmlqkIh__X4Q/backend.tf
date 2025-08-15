terraform {
  backend "s3" {
    bucket         = "iac-eks-with-modulo-wyller-tfstate"
    key            = "eks/dev/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-wyller"
  }
}
