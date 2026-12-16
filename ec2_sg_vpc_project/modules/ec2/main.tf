resource "aws_instance" "this" {
  for_each = var.instances

  ami                         = var.ami_id
  instance_type               = each.value.instance_type
  key_name                    = var.key_name
  subnet_id                   = var.subnet_ids[each.value.subnet_type]
  associate_public_ip_address = each.value.associate_public_ip
  vpc_security_group_ids      = [for sg in each.value.sg_keys : var.sg_ids[sg]]

  tags = { Name = "${var.name_prefix}-${each.key}" }
}