module "vpc" {
  source = "./modules/vpc"
}

module "public_subnet_1" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.0.1.0/24"
  availability_zone = "ap-south-1a"
  subnet_name       = "airline-public-1"
  map_public_ip     = true
  subnet_type       = "elb"


}

module "public_subnet_2" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.0.2.0/24"
  availability_zone = "ap-south-1b"
  subnet_name       = "airline-public-2"
  map_public_ip     = true
  subnet_type       = "elb"

}

module "private_subnet_1" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.0.11.0/24"
  availability_zone = "ap-south-1a"
  subnet_name       = "airline-private-1"
  subnet_type       = "internal_elb"

}
module "private_subnet_2" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = "10.0.12.0/24"
  availability_zone = "ap-south-1b"
  subnet_name       = "airline-private-2"
  subnet_type       = "internal_elb"



}


module "igw" {
  source = "./modules/igw"
  vpc_id = module.vpc.vpc_id
}

module "public_route_table" {
  source      = "./modules/route-table"
  vpc_id      = module.vpc.vpc_id
  route_table = "airline-public-route-table"
  //igw_id = module.igw.igw_id//
}


module "private_route_table" {
  source      = "./modules/route-table"
  vpc_id      = module.vpc.vpc_id
  route_table = "airline-private-route-table"



}
module "public_subnet_association_1" {
  source         = "./modules/route-table-association"
  subnet_id      = module.public_subnet_1.subnet_id
  route_table_id = module.public_route_table.route_table_id
}

module "public_subnet_association_2" {
  source         = "./modules/route-table-association"
  subnet_id      = module.public_subnet_2.subnet_id
  route_table_id = module.public_route_table.route_table_id
}

module "private_subnet_association_1" {
  source         = "./modules/route-table-association"
  subnet_id      = module.private_subnet_1.subnet_id
  route_table_id = module.private_route_table.route_table_id

}

module "private_subnet_association_2" {
  source         = "./modules/route-table-association"
  subnet_id      = module.private_subnet_2.subnet_id
  route_table_id = module.private_route_table.route_table_id

}



module "internet-route" {
  source         = "./modules/internet-route"
  route_table_id = module.public_route_table.route_table_id
  igw_id         = module.igw.igw_id
}

module "terraform_state_bucket" {
  source = "./modules/s3"
  bucket = "airlines-devops-terraform-state-unique123"
}

module "eks_role_assign" {
  source       = "./modules/eks"
  cluster_name = "eks_master_node"
  subnet_id = [
    module.private_subnet_1.subnet_id,
    module.private_subnet_2.subnet_id
  ]
}

module "nat_gateway" {
  source = "./modules/nat-gateway"

  nat_name         = "airline-nat-gateway"
  public_subnet_id = module.public_subnet_1.subnet_id
}

module "private_nat_route" {
  source = "./modules/nat-route"

  route_table_id = module.private_route_table.route_table_id
  nat_gateway_id = module.nat_gateway.nat_gateway_id
}