# Rol IAM que permite a la instancia EC2 asumir permisos
resource "aws_iam_role" "rol_ec2" {
  name = "${var.ambiente}-${var.aplicacion}-ec2-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })

  tags = {
    Name        = "${var.ambiente}-${var.aplicacion}-ec2-role"
    Environment = var.ambiente
    Application = var.aplicacion
  }
}

# Politica que permite leer el secreto de Secrets Manager
resource "aws_iam_role_policy" "acceso_secretos" {
  name = "${var.ambiente}-${var.aplicacion}-secrets-policy"
  role = aws_iam_role.rol_ec2.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "secretsmanager:GetSecretValue"
        ]
        Resource = var.arn_secreto
      }
    ]
  })
}

# Perfil de instancia que asocia el rol IAM a la EC2
resource "aws_iam_instance_profile" "perfil_ec2" {
  name = "${var.ambiente}-${var.aplicacion}-ec2-profile"
  role = aws_iam_role.rol_ec2.name
}
