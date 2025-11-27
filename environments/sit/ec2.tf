module "ec2" {
  source = "../../modules/ec2"

  ami = "ubuntu"
  instance_type = "t2.micro"
  azs = "us-east-1a"
  security_group_id = module.sg.security_group_id
  subnet_id = module.vpc.public_subnet_ids[0]
  instance_name = "ec2-test-sit"
  
  user_data = <<-EOF
  #!/bin/bash
  echo "testing" > /tmp/test.txt && cat /tmp/test.txt
  EOF
}