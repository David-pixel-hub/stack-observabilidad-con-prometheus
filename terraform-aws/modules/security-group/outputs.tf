output "ids_grupos_seguridad" {
  description = "ID del grupo de seguridad creado"
  value       = aws_security_group.sg_instancia.*.id
}
