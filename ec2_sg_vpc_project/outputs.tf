output "vpc_id" {
  value = module.vpc.vpc_id
}

output "security_group_ids" {
  value = module.sg.sg_ids
}

output "ec2_instances" {
  value = module.ec2.instance_details
}