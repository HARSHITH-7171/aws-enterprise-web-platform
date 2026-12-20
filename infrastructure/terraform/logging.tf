
resource "aws_cloudwatch_log_group" "ecs" {
  name              = "/ecs/enterprise-web-platform"
  retention_in_days = 7

  tags = {
    Name        = "enterprise-web-logs"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}
