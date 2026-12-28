resource "aws_route_table_association" "rt_subnet_asociation" {
  subnet_id      = var.subnet_id
  route_table_id = var.route_table_id
}

variable "subnet_id" {
  type = string
}

variable "route_table_id" {
  type = string
}