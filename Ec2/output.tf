output "instance_id" {
    value = aws_instance.web_server.instance_id
}
output "public_ip" {
    value = aws_instance.web_server.public_ip
}