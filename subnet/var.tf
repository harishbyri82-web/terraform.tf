variable "vpc_id" {
    description = "vpc id where subnets will be created"
}
variable "public_subnet_cidr" {
    description = "cidr block fir the private subnet"
    default = "10.0.1.0/24"
}
variable "private_subnet_cidr" {
    description = "cidr block for private subnet"
    default = "10.0.2.0/24"
}
variable "public_subnet_avilability_zone" {
    description = "avilability zone for public subnet"
    default = "ap-south-1a"
}
variable "private_subnet_avilability_zone" {
    description = "avilability zone for private subnet"
    default = "ap-south-1b"
}