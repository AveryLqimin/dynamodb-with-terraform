provider "aws" {
  region = "us-east-1"
}

resource "aws_dynamodb_table" "book_inventory" {
  name           = "avery-bookinventory"
  billing_mode   = "PAY_PER_REQUEST"  # No need to manage read/write capacity
  hash_key       = "ISBN"

  attribute {
    name = "ISBN"
    type = "S"
  }

  tags = {
    Name        = "BookInventory"
    Environment = "Dev"
  }
}
