provider "aws" {
  region = var.aws_region 
  default_tags {
    tags = {
      Owner       = "Oluwaseyi"
      Provisioned = "Terraform"
      Project     = var.project_name
      Environment = var.environment
    }
  }
}