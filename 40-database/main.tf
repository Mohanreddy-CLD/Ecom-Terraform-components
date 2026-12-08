resource "aws_instance" "mongo-db-database" {
  ami                    = data.aws_ami.mongodb.id
  instance_type          = var.mongodb_instance_type
  vpc_security_group_ids = [local.mongodb_sg_id]
  subnet_id              = local.database_subnet_id
  iam_instance_profile   =  "Terraform-ec2-role"    #"iam.user-profile-cretaed-in-IAM"
 

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}

resource "terraform_data" "mongodb" {
  triggers_replace = [
    aws_instance.mongo-db-database.id
  ]

  provisioner "file" {
    source     = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection {
    type        = "ssh"
    host        = aws_instance.mongo-db-database.private_ip
    user        = "ec2-user"
    password    = "DevOps321"
  }
  
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo /tmp/bootstrap.sh mongodb"
    ]
  }
}

#########################Redis Instance#########################
resource "aws_instance" "redis-db-database" {
  ami                    = data.aws_ami.redis.id
  instance_type          = var.redis_instance_type
  vpc_security_group_ids = [local.redis_sg_id]
  subnet_id              = local.database_subnet_id
  iam_instance_profile   =  "Terraform-ec2-role"    #"iam.user-profile-cretaed-in-IAM"

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-redis"
    }
  )
}

resource "terraform_data" "redis" {
  triggers_replace = [
    aws_instance.redis-db-database.id
  ]

  provisioner "file" {
    source     = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection {
    type        = "ssh"
    host        = aws_instance.redis-db-database.private_ip
    user        = "ec2-user"
    password    = "DevOps321"
  }
  
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo /tmp/bootstrap.sh redis"
    ]
  }
}

##########################MySQL Instance#########################
resource "aws_instance" "mysql-database" {
  ami                    = data.aws_ami.mysql.id
  instance_type          = var.mysql_instance_type
  vpc_security_group_ids = [local.mysql_sg_id]
  subnet_id              = local.database_subnet_id
  iam_instance_profile   =  "Terraform-ec2-role"    #"iam.user-profile-cretaed-in-IAM"

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mysql"
    }
  )
}

resource "terraform_data" "mysql" {
  triggers_replace = [
    aws_instance.mysql-database.id
  ]

  provisioner "file" {
    source     = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection {
    type        = "ssh"
    host        = aws_instance.mysql-database.private_ip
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

############rabbitmq Instance#########################
resource "aws_instance" "rabbitmq-database" {
  ami                    = data.aws_ami.rabbitmq.id
  instance_type          = var.rabbitmq_instance_type
  vpc_security_group_ids = [local.rabbitmq_sg_id]
  subnet_id              = local.database_subnet_id
 

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-rabbitmq"
    }
  )
}

resource "terraform_data" "rabbitmq" {
  triggers_replace = [
    aws_instance.rabbitmq-database.id
  ]

  provisioner "file" {
    source     = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  connection {
    type        = "ssh"
    host        = aws_instance.rabbitmq-database.private_ip
    user        = "ec2-user"
    password    = "DevOps321"
  }
  
  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo /tmp/bootstrap.sh rabbitmq"
    ]
  }
}


resource "aws_route53_record" "mongodb" {
  zone_id = var.route53_zone_id
  name    = "*.mongodb-dev.${zone_name}"
  type    = "A"
  ttl = 1
  records = [aws_instance.mongodb.private_ip]

  alias {
    name                   = module.backend_alb.dns_name
    zone_id                = module.backend_alb.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "mysql" {
  zone_id = var.route53_zone_id
  name    = "*.mysql-dev.${zone_name}"
  type    = "A"
  ttl = 1
  records = [aws_instance.mysql-database.private_ip]

  alias {
    name                   = module.backend_alb.dns_name
    zone_id                = module.backend_alb.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "redis" {
  zone_id = var.route53_zone_id
  name    = "*.redis-dev.${zone_name}"
  type    = "A"
  ttl = 1
  records = [aws_instance.redis.private_ip]

  alias {
    name                   = module.backend_alb.dns_name
    zone_id                = module.backend_alb.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "rabbitmq" {
  zone_id = var.route53_zone_id
  name    = "*.rabbitmq-dev.${zone_name}"
  type    = "A"
  ttl = 1
  records = [aws_instance.rabbitmq.private_ip]

  alias {
    name                   = module.backend_alb.dns_name
    zone_id                = module.backend_alb.zone_id
    evaluate_target_health = true
  }
}