resource "aws_s3_bucket" "alb_logs" {
  bucket = "${var.project}-${var.env}-alb-logs"

  force_destroy = true

  tags = {
    Name        = "alb-logs"
    Environment = var.env
  }
}

resource "aws_s3_bucket_ownership_controls" "logs" {
  bucket = aws_s3_bucket.alb_logs.id

  rule {
    object_ownership = "BucketOwnerPreferred"
  }
}

resource "aws_s3_bucket_acl" "logs_acl" {
  depends_on = [aws_s3_bucket_ownership_controls.logs]
  bucket     = aws_s3_bucket.alb_logs.id
  acl        = "private"
}

resource "aws_s3_bucket_lifecycle_configuration" "logs_lifecycle" {
  bucket = aws_s3_bucket.alb_logs.id

  rule {
    id     = "log-expiry"
    status = "Enabled"

    expiration {
      days = 30
    }
  }
}
