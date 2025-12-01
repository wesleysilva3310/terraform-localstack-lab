variable "ec2_names" {
  type = list(string)
  default = ["srv1", "srv2", "srv3", "srv4", "srv5", "srv6", "srv7", "srv8", "srv9", "srv10"]
}

resource "aws_instance" "ec2test" {
  for_each = toset(var.ec2_names)
  ami = var.ami
  instance_type = var.instance_type
  availability_zone = var.azs
  vpc_security_group_ids = [var.security_group_id]
  subnet_id = var.subnet_id

  tags = {
    Name = each.key
  }

  user_data = var.user_data
  
}