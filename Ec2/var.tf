variable "ami_id" {
    description = "ami id for Ec2 instance"
}
variable "instance_type" {
    description = "Ec2 instance type"
    default = "t2.micro"
}
variable "private_subnet_id" {
    description = "private subnet where the Ec2 instance will bw created"
}