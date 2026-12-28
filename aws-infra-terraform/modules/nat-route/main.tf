resource "aws_route" "nat_route_private" {
  route_table_id         = var.route_table_id
  destination_cidr_block = "0.0.0.0/0"
  nat_gateway_id         = var.nat_gateway_id
}

variable "route_table_id" {
  type = string
}

variable "nat_gateway_id" {
  type = string
}