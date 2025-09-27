resource "aws_iam_role" "ecs_task_execution" {
name = "${var.project}-ecs-exec-role"
assume_role_policy = data.aws_iam_policy_document.ecs_assume.json
}


data "aws_iam_policy_document" "ecs_assume" {
statement {
actions = ["sts:AssumeRole"]
principals { type = "Service"; identifiers = ["ecs-tasks.amazonaws.com"] }
}
}


resource "aws_iam_role_policy_attachment" "ecs_task_exec_attach" {
role = aws_iam_role.ecs_task_execution.name
policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}