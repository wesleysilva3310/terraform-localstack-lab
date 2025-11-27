variable "ami" {
  description = "Nome da imagem"
  type        = string
}

variable "instance_type" {
  description = "ec2 instance type"
  type        = string
}

variable "azs" {
    description = "availability zones"
    type = string
}

variable "security_group_id" {
  type = string
}

variable "subnet_id" {
  type = string
}

variable "instance_name" {
  type = string
}

variable "user_data" {
  type = string
  description = "User data for ec2 instance"
  default = null
}
