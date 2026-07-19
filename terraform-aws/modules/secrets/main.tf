# Referencia al secreto previamente creado en AWS Secrets Manager
# El secreto debe crearse manualmente antes de ejecutar Terraform:
#   aws secretsmanager create-secret \
#     --name prometheus-alertmanager-credentials \
#     --secret-string '{"email_to":"tu@gmail.com","email_from":"tu@gmail.com","email_username":"tu@gmail.com","email_password":"tu-app-password"}'

data "aws_secretsmanager_secret" "alertmanager" {
  name = var.nombre_secreto
}
