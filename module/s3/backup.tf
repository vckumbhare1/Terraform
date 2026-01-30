resource "aws_s3_bucket" "backups" {
  bucket = "${var.project}-${var.env}-backups"

  force_destroy = true

  tags = {
    Name        = "backups"
    Environment = var.env
  }
}

resource "aws_s3_bucket_versioning" "backups" {
  bucket = aws_s3_bucket.backups.id

  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "backups" {
  bucket = aws_s3_bucket.backups.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
