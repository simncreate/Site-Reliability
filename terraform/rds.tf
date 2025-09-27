resource "aws_db_subnet_group" "db_subnets" {
name = "${var.project}-db-subnets"
subnet_ids = aws_subnet.private[*].id
}


resource "aws_db_instance" "postgres" {
identifier = "${var.project}-db"
engine = "postgres"
instance_class = var.db_instance_class
allocated_storage = 20
username = var.db_username
password = var.db_password
db_subnet_group_name = aws_db_subnet_group.db_subnets.name
skip_final_snapshot = true
publicly_accessible = false
tags = { Name = "${var.project}-rds" }
}