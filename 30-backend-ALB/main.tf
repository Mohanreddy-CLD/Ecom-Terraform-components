
module "backend_alb" {
  source   = "terraform-aws-modules/alb/aws"
  internal = true
  name                  = "${var.project}-${var.environment}-backend-alb"
  vpc_id                = local.vpc_id
  subnets               = local.private_subnet_ids
  create_security_group = false
  deletion_protection = false
  security_groups       = [local.backend_alb_sg_id]

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-backend-alb"
    }
  )
}

resource "aws_lb_listener" "backend_alb_listener" {
  load_balancer_arn = module.backend_alb.arn
  port              = 80
  protocol          = "HTTP"

  default_action {
    type             = "fixed-response"
    fixed_response {
      content_type = "text/plain"
      message_body = "Backend ALB is working!"
      status_code  = "200"
    }
  }
}