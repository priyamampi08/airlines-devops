
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "airlines-devops-terraform-state-unique123"
    key          = "backend-bootstrap/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-south-1"
}

module "terraform_state_bucket" {
  source = "../modules/s3"

  bucket = "airlines-devops-terraform-state-unique123"
}

output "state_bucket_name" {
  value = module.terraform_state_bucket.bucket_id
}
