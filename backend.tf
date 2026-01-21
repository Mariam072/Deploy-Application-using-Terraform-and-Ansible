terraform {
  backend "s3" {
    bucket = "my-terraform-state-bucket-mariam"
    key    = "terraformproject/statefile.tfstate"
    region = "eu-west-1"
  }
}
