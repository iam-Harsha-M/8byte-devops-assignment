terraform {
  backend "s3" {
    bucket         = "REPLACE_TERRAFORM_STATE_BUCKET"
    key            = "8byte/dev/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "REPLACE_TERRAFORM_LOCK_TABLE"
    encrypt        = true
  }
}
