resource "aws_subnet" "subnet" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.cidr_block
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = var.map_public_ip

  tags = {
    Name = var.subnet_name

    "kubernetes.io/cluster/eks_master_node" = "shared"

    "kubernetes.io/role/${var.subnet_type}" = "1"
  }
}


variable "vpc_id" {
  type = string
}
variable "cidr_block" {
  type = string
}

variable "map_public_ip" {
  type    = bool
  default = false
}
variable "availability_zone" {
  type = string
}
variable "subnet_name" {
  type = string
}

variable "subnet_type" {
  type = string
}
