
resource "aws_ecr_repository" "application" {
  name                 = "enterprise-web-platform"
  image_tag_mutability = "MUTABLE"
  force_delete         = true

  image_scanning_configuration {
    scan_on_push = true
  }

  tags = {
    Name        = "enterprise-web-platform"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}
