terraform {
  backend "s3" {
    bucket         = "myterraform-bucket-145023571555-ap-south-1-an"
    key            = "test/terraform.tfstate"
    region         = "ap-south-1"
    encrypt        = true
    use_lockfile   = true
  }
}
