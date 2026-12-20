
# CloudFront Origin Access: ALB

resource "aws_cloudfront_distribution" "application" {
  enabled         = true
  comment         = "Enterprise Web Platform CDN"
  is_ipv6_enabled = true
  price_class     = "PriceClass_100"

  origin {
    domain_name = "enterprise-web-alb-1002284453.ap-south-1.elb.amazonaws.com"
    origin_id   = "enterprise-web-alb"

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "http-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id       = "enterprise-web-alb"
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods = [
      "DELETE",
      "GET",
      "HEAD",
      "OPTIONS",
      "PATCH",
      "POST",
      "PUT"
    ]

    cached_methods = [
      "GET",
      "HEAD"
    ]

    forwarded_values {
      query_string = true
      headers      = ["*"]

      cookies {
        forward = "all"
      }
    }

    min_ttl     = 0
    default_ttl = 0
    max_ttl     = 0

    compress = true
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }

  tags = {
    Name        = "enterprise-web-cloudfront"
    Environment = "prototype"
    Project     = "aws-enterprise-web-platform"
  }
}
