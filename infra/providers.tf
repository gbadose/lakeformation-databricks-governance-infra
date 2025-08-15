provider "aws" {
  region = var.aws_region
  profile = var.aws_profile
}

provider "aws" {
  alias = "india"
  region = "ap-south-1"
}