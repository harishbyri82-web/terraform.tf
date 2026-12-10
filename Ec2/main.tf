resource "aws_instance" "web_server" {
    ami = var.ami_id
    instance_type = var.instance_type
    subnet_id = var.private_subnet_id
    associate_public_ip_address = false
    
    user_data = <<-EOT
                #!/bin/bash
                apt update -y
                apt install -y httpd
                echo "hello world!" > /var/www/html/index.html
                EOT

    tags ={
        name = "private Ec2 instance"
    }
}