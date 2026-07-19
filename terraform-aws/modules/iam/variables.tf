variable "ambiente" {
  type        = string
  description = "Nombre del ambiente"
}

variable "aplicacion" {
  type        = string
  description = "Nombre de la aplicacion"
}

variable "arn_secreto" {
  type        = string
  description = "ARN del secreto al que la instancia EC2 necesita acceso"
}
