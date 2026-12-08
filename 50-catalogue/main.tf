resource "aws_lb_target_group" "app" {
  name        = "${var.project}-${var.environment}-catalogue-tg"
  port        = 8080
  protocol    = "HTTP"
  vpc_id      = local.vpc_id


  health_check {
    path                = "/health"
    interval            = 5
    matcher            = "200-299"
    timeout             = 2
    healthy_threshold   = 3
    unhealthy_threshold = 3
  }
}

resource "aws_instance" "catalogue" {
  ami                    = data.aws_ami.joindevops.id
  instance_type          = var.catalogue_instance_type
  vpc_security_group_ids = [local.catalogue_sg_id]
  subnet_id              = element(local.catalogue_subnet_ids, 0)
  #iam_instance_profile   =  "Terraform-ec2-role"    #"iam.user-profile-cretaed-in-IAM"

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-catalogue"
    }
  )
}

resource "terraform_data" "catalogue" {
  triggers_replace = [
    aws_instance.catalogue.id
  ]

  provisioner "file" {
    source     = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection {
    type        = "ssh"
    host        = aws_instance.catalogue.private_ip
    user        = "ec2-user"
    password    = "DevOps321"
  }
  
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo /tmp/bootstrap.sh mysql"
    ]
  }
}

resource "aws_route53_record" "catalogue" {
  zone_id = var.route53_zone_id
  name    = "*.catalogue-dev.${zone_name}"
  type    = "A"
  ttl = 1
  records = [aws_instance.catalogue.private_ip]

  alias {
    name                   = module.catalogue_alb.dns_name
    zone_id                = module.catalogue_alb.zone_id
    evaluate_target_health = true
  }
}