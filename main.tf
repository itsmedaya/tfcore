provider "aws" {
  region = "us-east-1"

  assume_role {
    role_arn = "arn:aws:iam::123456789012:role/TerraformDeploymentRole"
  }
}

########################################
# EC2 Key Pair
########################################
resource "aws_key_pair" "my_key" {
  key_name   = "my-ec2-key"   # Name of the key pair in AWS
  public_key = file("~/.ssh/id_rsa.pub")  # Path to your local public key
}

################################################################################
Role Trust Policy (TerraformDeploymentRole)
The role must trust the IAM user  (or the account that owns it).
Update the assume role policy document of  to include the user:

{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::123456789012:user/dam"
      },
      "Action": "sts:AssumeRole"
    }
  ]
}
########################################################################################################################
User Permissions (dam)
The IAM user  also needs permission to call .
Attach a policy to the user

{
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": "sts:AssumeRole",
      "Resource": "arn:aws:iam::123456789012:role/TerraformDeploymentRole"
    }
  ]
}
########################################################################################################################
########################################################################################################################
