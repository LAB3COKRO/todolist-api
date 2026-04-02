output "ec2_public_ip" {
  description = "Elastic IP EC2."
  value       = aws_eip.app_eip.public_ip
}

output "ec2_ssh_command" {
  description = "Command SSH ke EC2."
  value       = var.ec2_key_name == null ? "Set ec2_key_name dulu untuk SSH." : "ssh -i <path-private-key>.pem ec2-user@${aws_eip.app_eip.public_ip}"
}

output "rds_endpoint" {
  description = "Endpoint MySQL RDS."
  value       = aws_db_instance.mysql.address
}

output "api_gateway_url" {
  description = "Invoke URL API Gateway."
  value       = aws_apigatewayv2_stage.prod.invoke_url
}

output "example_get_tasks" {
  description = "Contoh test endpoint GET tasks."
  value       = "curl ${aws_apigatewayv2_stage.prod.invoke_url}/tasks"
}
