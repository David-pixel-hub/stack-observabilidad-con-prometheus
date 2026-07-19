output "arn_secreto" {
  description = "ARN del secreto en Secrets Manager"
  value       = data.aws_secretsmanager_secret.alertmanager.arn
}

output "nombre_secreto" {
  description = "Nombre del secreto en Secrets Manager"
  value       = data.aws_secretsmanager_secret.alertmanager.name
}
