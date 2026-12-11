terraform {
  backend "s3" {
    bucket       = "aws-terraform-platform-tfstate-254265894733"
    key          = "aws-dev/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}
