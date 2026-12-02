output "bastion_key_name" {
  description = "Generated EC2 key pair name"
  value       = aws_key_pair.bastion.key_name
}

output "bastion_private_key_s3_uri" {
  description = "S3 location of the generated bastion private key"
  value       = "s3://${aws_s3_object.bastion_private_key.bucket}/${aws_s3_object.bastion_private_key.key}"
}
