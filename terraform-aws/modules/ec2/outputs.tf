output "estado_instancia" {
  description = "Estado de la instancia EC2"
  value       = aws_instance.instancia_ec2.*.instance_state
}

output "dns_publico_instancia" {
  description = "Direccion DNS publica de la instancia EC2"
  value       = aws_instance.instancia_ec2.*.public_dns
}

output "ip_publica_instancia" {
  description = "Direccion IP publica de la instancia EC2"
  value       = aws_instance.instancia_ec2.*.public_ip
}
