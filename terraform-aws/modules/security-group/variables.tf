variable "region" {
  type        = string
  description = "Region de AWS para el grupo de seguridad"
}

variable "id_vpc" {
  type        = string
  description = "ID de la VPC asociada al grupo de seguridad"
}

variable "etiquetas" {
  default     = {}
  type        = map(string)
  description = "Etiquetas adicionales para los recursos"
}

variable "nombre" {
  type        = string
  description = "Nombre base de los recursos"
}

variable "ambiente" {
  type        = string
  description = "Nombre del ambiente"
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

variable "puerto_origen_ingreso_cidr" {
  type        = list(number)
  description = "Lista de puertos de origen para reglas de ingreso CIDR"
}

variable "puerto_destino_ingreso_cidr" {
  type        = list(number)
  description = "Lista de puertos de destino para reglas de ingreso CIDR"
}

variable "protocolo_ingreso_cidr" {
  type        = list(string)
  description = "Lista de protocolos para reglas de ingreso CIDR"
}

variable "descripcion_ingreso_cidr" {
  type        = list(string)
  description = "Descripcion para las reglas de ingreso"
}

variable "bloque_cidr_ingreso" {
  type        = list(string)
  description = "Lista de bloques CIDR para reglas de ingreso"
}

variable "puerto_origen_egreso_cidr" {
  type        = list(number)
  description = "Lista de puertos de origen para reglas de egreso CIDR"
}

variable "puerto_destino_egreso_cidr" {
  type        = list(number)
  description = "Lista de puertos de destino para reglas de egreso CIDR"
}

variable "protocolo_egreso_cidr" {
  type        = list(any)
  description = "Lista de protocolos para reglas de egreso CIDR"
}

variable "bloque_cidr_egreso" {
  type        = list(string)
  description = "Lista de bloques CIDR para reglas de egreso"
}

variable "crear_ingreso_cidr" {
  type        = bool
  description = "Habilitar o deshabilitar reglas de ingreso CIDR"
}

variable "crear_egreso_cidr" {
  type        = bool
  description = "Habilitar o deshabilitar reglas de egreso CIDR"
}
