Create a Backend Config File
Make a file called :
bucket         = "my-terraform-state-bucket"   # S3 bucket for state
key            = "ec2/terraform.tfstate"       # Path to state file
region         = "us-east-1"
dynamodb_table = "terraform-locks"             # Optional: for state locking
encrypt        = true

role_arn       = "arn:aws:iam::123456789012:role/TerraformDeploymentRole"


Reference Backend in Terraform
In your  (or wherever you define the backend):
terraform {
  backend "s3" {}
}

provider "aws" {
  region = "us-east-1"

  assume_role {
    role_arn = var.role_arn
  }
}

variable "role_arn" {
  description = "IAM role ARN for Terraform deployment"
  type        = string
}



Initialize with Backend Config
Run Terraform init with the backend file

terraform init -backend-config=backend.tfvars
