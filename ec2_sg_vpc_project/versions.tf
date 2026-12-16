terraform {
  required_version = ">= 1.11"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # Uncomment for real-time team state storage (requires an existing S3 bucket)
  # backend "s3" {
  #   bucket       = "my-terraform-state-bucket-unique"
  #   key          = "dev/network-ec2/terraform.tfstate"
  #   region       = "ap-southeast-2"
  #   encrypt      = true
  #   use_lockfile = true
  # }
}