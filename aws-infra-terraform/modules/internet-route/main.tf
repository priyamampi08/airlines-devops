resource "aws_route" "internet_route" {
  route_table_id         = var.route_table_id
  destination_cidr_block = "0.0.0.0/0"
  gateway_id             = var.igw_id
}

variable "route_table_id" {
  type = string
}

variable "igw_id" {
  type = string
}