resource "aws_security_group" "ecs_sg" {
name = "${var.project}-ecs-sg"
vpc_id = aws_vpc.main.id
ingress { from_port = 8000; to_port = 8000; protocol = "tcp"; cidr_blocks = [aws_vpc.main.cidr_block] }
egress { from_port = 0; to_port = 0; protocol = "-1"; cidr_blocks = ["0.0.0.0/0"] }
}


resource "aws_ecs_task_definition" "app_task" {
family = "${var.project}-task"
cpu = "512"
memory = "1024"
network_mode = "awsvpc"
requires_compatibilities = ["FARGATE"]
execution_role_arn = aws_iam_role.ecs_task_execution.arn


container_definitions = jsonencode([
{
name = "app"
image = "${aws_ecr_repository.app.repository_url}:${var.image_tag}"
essential = true
portMappings = [{ containerPort = 8000, hostPort = 8000, protocol = "tcp" }]
logConfiguration = { logDriver = "awslogs", options = { "awslogs-group" = "/ecs/${var.project}", "awslogs-region" = var.region, "awslogs-stream-prefix" = "ecs" } }
}
])
}


resource "aws_ecs_service" "app_service" {
name = "${var.project}-service"
cluster = aws_ecs_cluster.cluster.id
task_definition = aws_ecs_task_definition.app_task.arn
desired_count = 2
launch_type = "FARGATE"


network_configuration {
subnets = aws_subnet.private[*].id
security_groups = [aws_security_group.ecs_sg.id]
assign_public_ip = false
}
depends_on = [aws_lb_listener.http]
}