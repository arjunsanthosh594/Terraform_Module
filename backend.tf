terraform {
 backend "s3" {
  bucket      = "s3-bucket-arjun-01"
  key          = "Terraform_Module/terraform.tfstate"
  region       = "ap-south-1"
  encrypt      = true
  use_lockfile = true
 }
}
