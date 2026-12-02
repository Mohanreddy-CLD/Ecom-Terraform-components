# resource "aws_key_pair" "openvpn" {
#   key_name   = "${var.project}-${var.environment}-openvpn"
#   public_key = file("C:\\Users\\naga.mohan.devireddy\\Downloads\\codes\\ECOM-INFRA\\21-VPN\\openvpn.pub")
# }

# resource "aws_instance" "vpn" {
#   ami_id                 = ami-0795980213db74e77
#   instance_type          = t2.micro
#   vpc_security_group_ids = [local.vpn_sg_id]
#   subnet_id              = local.vpn_subnet_id
#   key_name               = aws_key_pair.openvpn.key_name
  
  
#   tags = merge(
#     local.common_tags,
#     {
#       Name = "${var.project}-${var.environment}-vpn"
#     }
#   )
# }

# main.tf
resource "aws_key_pair" "openvpn" {
  key_name   = "${var.project}-${var.environment}-openvpn"
  public_key = file("C:\\Users\\naga.mohan.devireddy\\Downloads\\codes\\ECOM-INFRA\\21-VPN\\openvpn.pub")
}

resource "aws_instance" "vpn" {
  ami                    = "ami-0795980213db74e77"
  instance_type          = "t2.micro"
  vpc_security_group_ids = [local.vpn_sg_id]
  subnet_id              = local.vpn_subnet_id
  key_name               = aws_key_pair.openvpn.key_name

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-vpn"
    }
  )
}