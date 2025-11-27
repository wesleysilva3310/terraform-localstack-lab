module "sg" {
  source = "../../modules/security_group"
  name = "sg_ec2"
  description = "Security Group for EC2"
  vpc_id = module.vpc.vpc_id
}