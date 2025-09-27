resource "aws_security_group" "alb_sg" {
name = "${var.project}-alb-sg"
vpc_id = aws_vpc.main.id
ingress { from_port = 80; to_port = 80; protocol = "tcp"; cidr_blocks = ["0.0.0.0/0"] }
egress { from_port = 0; to_port = 0; protocol = "-1"; cidr_blocks = ["0.0.0.0/0"] }
}


resource "aws_lb" "alb" {
name = "${var.project}-alb"
internal = false
load_balancer_type = "application"
subnets = aws_subnet.public[*].id
security_groups = [aws_security_group.alb_sg.id]
}


resource "aws_lb_target_group" "tg" {
name = "${var.project}-tg"
port = 8000
protocol = "HTTP"
target_type = "ip"
vpc_id = aws_vpc.main.id
health_check { path = "/"; matcher = "200-399" }
}


resource "aws_lb_listener" "http" {
load_balancer_arn = aws_lb.alb.arn
port = 80
protocol = "HTTP"
default_action { type = "forward"; target_group_arn = aws_lb_target_group.tg.arn }
}


resource "aws_lb_target_group_attachment" "app_tg_attach" {
count = length(aws_ecs_service.app_service.*.id) > 0 ? 1 : 0
target_group_arn = aws_lb_target_group.tg.arn
target_id = aws_ecs_service.app_service.id
port = 8000
}