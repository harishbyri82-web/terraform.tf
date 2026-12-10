resource "aws_vpc" "main_vpc" {
    cidr_block = var.cidr_block
    eneble_dns_support = true
    eneble_dns_names = true

    tags = {
        name = "my_vpc"
    }
}