provider "aws" {
  region = "us-east-1"
}

module "secure_s3" {
  source         = "../"
  bucket_name    = "my-secure-bucket-0123456789"
  enable_logging = false

  tags = {
    Environment = "Dev"
    Owner       = "CloudSecurityEngineer"
  }
}
