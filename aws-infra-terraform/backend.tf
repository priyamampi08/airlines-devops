terraform {
  backend "s3" {
    bucket       = "airlines-devops-terraform-state-unique123"
    key          = "airlines-devops/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}