resource "aws_lb" "app_lb" {
    name = "app_lb"
    internal = false
    load_balacer_type = "application"
    security_groups = var.security_groups
    subnet = var.subnet
    enable_deletion_protection = false
    idle_timeout = 3600
    enable_cross_zone_load_balancing = true
}
resource "aws_lb_target_group" "target_group" {
    name = "target_group"
    port = 80
    protocol = "HTTP"
    vpc_id = var.vpc_id
}
resource "aws_lb_listner" "http" {
    load_balacer_arn = aws_lb.app_lb.arn
    port = "80"
    protocol = "HTTP"
     default_action {
        type = "fixed-responce"
        fixed_responce {
            ststus_code = "200"
            content_type = "text/plain"
            message_body = "hello from ALB"
        }
     }
}

resource "aws_lb_target_group_attachment" "web_server" {
    target_group_arn = aws_lb_target_group.target_group_arn
    target_id = var.ec2_instance_id
    port = 80
}













