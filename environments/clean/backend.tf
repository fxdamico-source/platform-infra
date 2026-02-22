terraform {
  backend "s3" {
    bucket         = "frank-platform-terraform-state"
    key            = "clean/terraform.tfstate"
    region         = "us-west-2"
    dynamodb_table = "terraform-locks"
  }
}