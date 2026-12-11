output "vpc_id" {
  value = aws_vpc.main.id
}

output "web_private_ip" {
  value = aws_instance.web.private_ip
}

output "web_public_ip" {
  value = aws_eip.web.public_ip
}

output "controller_private_ip" {
  value = aws_instance.controller.private_ip
}

output "monitoring_private_ip" {
  value = aws_instance.monitoring.private_ip
}

output "ecr_repository_url" {
  value = aws_ecr_repository.app.repository_url
}
