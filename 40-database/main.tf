resource "aws_instance" "mongo-db-database" {
  ami                    = data.aws_ami.mongodb.id
  instance_type          = var.mongodb_instance_type
  vpc_security_group_ids = [local.mongodb_sg_id]
  subnet_id              = local.database_subnet_id
 

  tags = merge(
    local.common_tags,
    {
      Name = "${var.project}-${var.environment}-mongodb"
    }
  )
}

resource "terraform_data" "mongodb" {
  trigger_replace = "${aws_instance.mongo-db-database.id}"
  provisioner "local-exec" 
    command = "
  
}