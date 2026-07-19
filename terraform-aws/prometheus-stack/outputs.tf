output "estado_instancia" {
  description = "Estado de la instancia EC2"
  value       = module.ec2.estado_instancia
}

output "dns_publico_instancia" {
  description = "Direccion DNS publica de la instancia EC2"
  value       = module.ec2.dns_publico_instancia
}

output "ip_publica_instancia" {
  description = "Direccion IP publica de la instancia EC2"
  value       = module.ec2.ip_publica_instancia
}
