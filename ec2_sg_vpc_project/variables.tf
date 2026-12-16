variable "aws_region" {
  description = "AWS region for deployment"
  type        = string
}

variable "project_name" {
  description = "Project name used for resource naming and tags"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, stage, prod)"
  type        = string

  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be one of: dev, stage, or prod."
  }
}

variable "vpc_cidr" {
  type = string
}

variable "public_subnet_cidr" {
  type = string
}

variable "private_subnet_cidr" {
  type = string
}

variable "enable_nat_gateway" {
  description = "Set true in production so private subnet servers have outbound internet"
  type        = bool
  default     = false
}

variable "ami_id" {
  type = string
}

variable "key_name" {
  type = string
}

variable "security_groups" {
  description = "Map of Security Groups and their ingress/egress rules"
  type = map(object({
    description = string
    ingress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
    egress_rules = list(object({
      description = string
      from_port   = number
      to_port     = number
      protocol    = string
      cidr_blocks = list(string)
    }))
  }))
}

variable "instances" {
  description = "Map of EC2 instances to create"
  type = map(object({
    instance_type       = string
    subnet_type         = string       # "public" or "private"
    associate_public_ip = bool
    sg_keys             = list(string) # Keys matching var.security_groups
  }))
}