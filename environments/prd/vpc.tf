module "vpc" {
  source = "../../modules/vpc"

  vpc_name        = "prd-vpc"
  cidr_block      = "10.0.0.0/16"
  public_subnets  = ["10.0.10.0/24", "10.0.20.0/24"]
  private_subnets = ["10.0.30.0/24", "10.0.40.0/24"]
  azs             = ["us-east-1a", "us-east-1b"]
}