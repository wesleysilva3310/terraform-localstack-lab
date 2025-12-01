output "instance_id" {
  value = values(aws_instance.ec2test)[*].id
}