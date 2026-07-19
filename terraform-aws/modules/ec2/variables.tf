variable "region" {
  type        = string
  description = "Region de AWS para la instancia EC2"
}

variable "tamano_volumen" {
  type        = number
  description = "Tamano del volumen raiz en GB"
}

variable "ami_id" {
  type        = string
  description = "ID de la AMI para la instancia EC2"
}

variable "tipo_instancia" {
  type        = string
  description = "Tipo de instancia EC2"
}

variable "nombre_llave" {
  type        = string
  description = "Nombre del par de llaves SSH para acceso a la instancia"
}

variable "cantidad_instancias" {
  type        = number
  description = "Cantidad de instancias EC2 a crear"
}

variable "ids_subredes" {
  type        = list(string)
  description = "IDs de las subredes donde se desplegaran las instancias"
}

variable "etiquetas" {
  default     = {}
  type        = map(string)
  description = "Etiquetas adicionales para los recursos"
}

variable "nombre" {
  type        = string
  description = "Nombre base para los recursos"
}

variable "ambiente" {
  type        = string
  description = "Nombre del ambiente (dev, staging, prod)"
}

variable "propietario" {
  type        = string
  description = "Nombre del propietario del recurso"
}

variable "centro_costos" {
  type        = string
  description = "Identificador del centro de costos"
}

variable "aplicacion" {
  type        = string
  description = "Nombre de la aplicacion asociada al recurso"
}

variable "ids_grupos_seguridad" {
  type        = list(string)
  description = "Lista de IDs de grupos de seguridad para la instancia EC2"
}

variable "perfil_iam_instancia" {
  type        = string
  description = "Nombre del perfil de instancia IAM para la EC2"
  default     = ""
}

variable "nombre_secreto" {
  type        = string
  description = "Nombre del secreto en AWS Secrets Manager"
  default     = ""
}

variable "repositorio_git" {
  type        = string
  description = "URL del repositorio Git a clonar en la instancia EC2"
  default     = ""
}
