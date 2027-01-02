terraform {
  backend "s3" {
    bucket       = "workout-platform-tfstate-1"
    key          = "sandbox/terraform.tfstate"
    region       = "us-east-1"
    use_lockfile = true
    encrypt      = true
  }
}
