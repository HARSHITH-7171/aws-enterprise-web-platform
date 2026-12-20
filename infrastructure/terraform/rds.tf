
variable "db_password" {
  description = "Master password for the prototype PostgreSQL database"
  type        = string
  sensitive   = true
}

resource "aws_db_subnet_group" "main" {
  name       = "enterprise-db-subnet-group"
  subnet_ids = aws_subnet.private[*].id

  tags = {
    Name        = "enterprise-db-subnet-group"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}

resource "aws_db_instance" "main" {
  identifier = "enterprise-web-db"

  engine         = "postgres"
  instance_class = "db.t4g.micro"

  allocated_storage = 20
  storage_type      = "gp3"
  storage_encrypted = true

  db_name  = "enterprise_web_platform"
  username = "appadmin"
  password = var.db_password
  port     = 5432

  db_subnet_group_name   = aws_db_subnet_group.main.name
  vpc_security_group_ids = [aws_security_group.rds.id]
  publicly_accessible    = false

  multi_az                = false
  deletion_protection     = false
  skip_final_snapshot     = true
  backup_retention_period = 0

  tags = {
    Name        = "enterprise-web-db"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}
