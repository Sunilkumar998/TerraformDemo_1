#create bucket 
terraform {
  backend "s3" {
    bucket         = "sunny-terraform-state-bucket-2026"
    key            = "terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}