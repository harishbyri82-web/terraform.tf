resuorce "aws_subnet" "public_subnet" {
    vpc_id = var.vpc_id
    cidr_blick = var.public_subnet_cidr
    avilability_zone = var.public_subnet_avilability_zone
    map_public_ip_on_launch = "true"
    
    tags = {
        name = "public_subnet"
    }
}
resource "aws_subnet" "privare_subnet" {
    vpc_id = var.vpc_id
    cidr_block = var.private_subnet_cidr
    avilability_zone = var.privare_subnet_avilability_zone

    tags = {
        name = "private_subnet"
    }
}