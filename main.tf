# Create the main S3 bucket
resource "aws_s3_bucket" "secure" {
  bucket = var.bucket_name
  tags   = var.tags
}

# Enable or disable versioning based on variable
resource "aws_s3_bucket_versioning" "this" {
  bucket = aws_s3_bucket.secure.id

  versioning_configuration {
    status = var.enable_versioning ? "Enabled" : "Suspended"
  }
}

# Block all public access to the bucket
resource "aws_s3_bucket_public_access_block" "this" {
  bucket = aws_s3_bucket.secure.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Enable server-side encryption using AES256
resource "aws_s3_bucket_server_side_encryption_configuration" "this" {
  bucket = aws_s3_bucket.secure.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Enable access logging if enabled
resource "aws_s3_bucket_logging" "this" {
  count         = var.enable_logging ? 1 : 0
  bucket        = aws_s3_bucket.secure.id
  target_bucket = var.logging_bucket_name
  target_prefix = "logs/"
}
