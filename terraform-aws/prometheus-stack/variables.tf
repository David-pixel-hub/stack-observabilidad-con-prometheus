variable "region" {
  type        = string
  description = "Region de AWS para los recursos"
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
  description = "Nombre del par de llaves SSH"
}

variable "cantidad_instancias" {
  type        = number
  description = "Cantidad de instancias EC2 a crear"
}

variable "ids_subredes" {
  type        = list(string)
  description = "IDs de las subredes"
}

variable "id_vpc" {
  type        = string
  description = "ID de la VPC para el grupo de seguridad"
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
  description = "Nombre de la aplicacion"
}

# Variables de reglas de ingreso CIDR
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

# Variables de reglas de egreso CIDR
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

# Variable del repositorio
variable "repositorio_git" {
  type        = string
  description = "URL del repositorio Git a clonar en la instancia"
}
