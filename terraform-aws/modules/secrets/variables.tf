variable "nombre_secreto" {
  type        = string
  description = "Nombre del secreto en AWS Secrets Manager (debe existir previamente)"
  default     = "prometheus-alertmanager-credentials"
}
