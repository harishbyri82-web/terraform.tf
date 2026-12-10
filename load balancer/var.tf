variable "subnets" {
    description = "subnets to deploy the load balaencer"
}
variable "security_groups" {
    description = "security groups to associate with load balaencer"
}
variable "vpc_id" {
    description = "vpc id"
}
variable "ec2_instance_id" {
    description = "ec2 instance id"
}