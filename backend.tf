terraform {
  backend "s3" {
    bucket         = "avery-terraform-state"   # Replace with your S3 bucket name
    key            = "dynamodb/avery-bookinventory.tfstate"
    region         = "us-east-1"
    dynamodb_table = "avery-terraform-lock"   # For state locking
    encrypt        = true
  }
}