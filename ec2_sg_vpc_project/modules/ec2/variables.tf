variable "name_prefix" { type = string }
variable "ami_id" { type = string }
variable "key_name" { type = string }
variable "subnet_ids" { type = map(string) }
variable "sg_ids" { type = map(string) }
variable "instances" { type = any }