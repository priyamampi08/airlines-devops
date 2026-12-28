resource "aws_internet_gateway" "igw" {
  vpc_id = var.vpc_id
  tags = {
    Name = var.igw_name
  }
}


variable "vpc_id" {
  type = string
}

variable "igw_name" {
  type    = string
  default = "internet-gateway-mumbai"
}