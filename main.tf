provider "aws" {
  region = "us-east-1" # or your preferred AWS region
}

resource "random_id" "id" {
  byte_length = 4
}

resource "aws_s3_bucket" "test_bucket" {
  bucket        = "gitlab-oidc-bucket-${random_id.id.hex}"
  force_destroy = true
}
