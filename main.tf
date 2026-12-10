provider "aws" {
    region = "ap-south-1"
}

module "vpc" {
    source = "./vpc"
    cidr_block = "10.0.0.0/16"
}

module "subnet" {
    source = "./subnet"
    vpc_id = module.vpc.vpc_id
    public_subnet_cidr = "10.0.1.o/24"
    private_subnet_cidr = "10.0.2.0/24"
    public_subnet_avilability_zone = "ap-south-1a"
    private_subnet_avilability_zone = "ap-south-1b"
}

module "internet_gateway" {
    source = "./igw"
    vpc_id = module.vpc.vpc_id
}

module "nat_gateway" {
    source = "./nat_eip"
    public_subnet_id = module.subnet.public_subnet_id
}

module "route_table" {
    source = "./route_table"
    vpc_id = module.vpc.vpc_id
    internet_gateway_id = module.internet_gateway.internet_gateway_id
    nat_gateway_id = module.nat_gateway.nat_gateway_id
    public_subnet_id = module.subnet.public_subnet_id
    private_subnet_id = module.subnet.private_subnet_id
}

module "ec2_instance" {
    source = "./ec2"
    ami_id = "ami-0dee22c13ea7a9a67"
    instance_type = "t2.micro"
    private_subnet_id = module.subnet.private_subnet_id
}

module "load_balancer" {
    source = "./load_balancer"
    vpc_id = module.vpc.vpc_id
    subnets = [module.subnets.public_subnet_id,module.subnets.private_subnet_id]
    security_groups = []
    ec2_instance_id = module.ec2_instance.instance_id
}













