resource "aws_eip" "nat_eip" {
  domain = "vpc"

  tags = {
    Name = "${var.nat_name}-eip"
  }
}

resource "aws_nat_gateway" "nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = var.public_subnet_id

  tags = {
    Name = var.nat_name
  }
}

variable "nat_name" {
  type = string
}

variable "public_subnet_id" {
  type = string
}

