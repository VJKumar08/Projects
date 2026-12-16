aws_region          = "ap-southeast-2"
project_name        = "terra-app"
environment         = "dev"
vpc_cidr            = "10.0.0.0/16"
public_subnet_cidr  = "10.0.1.0/24"
private_subnet_cidr = "10.0.2.0/24"
enable_nat_gateway  = false

ami_id   = "ami-0956c0e8f810294ef"
key_name = "AWS_keyVJ"

security_groups = {
  public-web-sg = {
    description = "Security group for public web/bastion server"
    ingress_rules = [
      {
        description = "Allow HTTP"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      },
      {
        description = "Allow SSH (restrict to your IP in prod)"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
    egress_rules = [
      {
        description = "Allow all outbound"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }

  private-app-sg = {
    description = "Security group for private app server"
    ingress_rules = [
      {
        description = "Allow App traffic only from Public Subnet"
        from_port   = 8080
        to_port     = 8080
        protocol    = "tcp"
        cidr_blocks = ["10.0.1.0/24"]
      },
      {
        description = "Allow SSH only from Public Subnet (Bastion)"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp"
        cidr_blocks = ["10.0.1.0/24"]
      }
    ]
    egress_rules = [
      {
        description = "Allow all outbound"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]
      }
    ]
  }
}

instances = {
  public-web = {
    instance_type       = "t3.micro"
    subnet_type         = "public"
    associate_public_ip = true
    sg_keys             = ["public-web-sg"]
  }

  private-app = {
    instance_type       = "t3.medium"
    subnet_type         = "private"
    associate_public_ip = false
    sg_keys             = ["private-app-sg"]
  }
}