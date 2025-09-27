resource "aws_efs_file_system" "efs" {
creation_token = "${var.project}-efs"
tags = { Name = "${var.project}-efs" }
}


resource "aws_security_group" "efs_sg" {
name = "${var.project}-efs-sg"
vpc_id = aws_vpc.main.id
ingress { from_port = 2049; to_port = 2049; protocol = "tcp"; cidr_blocks = ["10.0.0.0/8"] }
egress { from_port = 0; to_port = 0; prot