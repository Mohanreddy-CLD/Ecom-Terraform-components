resource "aws_instance" "bastion" {
  ami                    = data.aws_ami.bastion.id
  instance_type          = var.bastion_instance_type
  vpc_security_group_ids = [local.bastion_sg_id]
  subnet_id              = local.bastion_subnet_id
  key_name               = aws_key_pair.bastion.key_name

  depends_on = [aws_s3_object.bastion_private_key]

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-bastion"
    }
  )
}

resource "tls_private_key" "bastion" {
  algorithm = "RSA"
  rsa_bits  = 2048
}

resource "aws_key_pair" "bastion" {
  key_name   = "${var.project}-${var.environment}-bastion"
  public_key = tls_private_key.bastion.public_key_openssh

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-bastion"
    }
  )
}

resource "aws_s3_object" "bastion_private_key" {
  bucket                 = "ecom-terraform-state-unique-dev-1"
  key                    = "bastion/${var.project}-${var.environment}/id_rsa"
  content                = tls_private_key.bastion.private_key_pem
  content_type           = "application/x-pem-file"
  server_side_encryption = "AES256"
}