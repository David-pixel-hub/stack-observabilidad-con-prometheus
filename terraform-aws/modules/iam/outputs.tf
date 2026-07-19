output "nombre_perfil_instancia" {
  description = "Nombre del perfil de instancia IAM"
  value       = aws_iam_instance_profile.perfil_ec2.name
}

output "arn_rol" {
  description = "ARN del rol IAM"
  value       = aws_iam_role.rol_ec2.arn
}
