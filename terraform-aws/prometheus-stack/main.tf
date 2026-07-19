provider "aws" {
  region = var.region
}

# Modulo de secretos - referencia al secreto existente en Secrets Manager
module "secretos" {
  source = "../modules/secrets"
}

# Modulo IAM - crea rol y perfil de instancia con acceso al secreto
module "iam" {
  source      = "../modules/iam"
  ambiente    = var.ambiente
  aplicacion  = var.aplicacion
  arn_secreto = module.secretos.arn_secreto
}

# Modulo EC2 - crea la instancia con el stack de monitoreo
module "ec2" {
  source               = "../modules/ec2"
  region               = var.region
  ami_id               = var.ami_id
  tipo_instancia       = var.tipo_instancia
  nombre_llave         = var.nombre_llave
  cantidad_instancias  = var.cantidad_instancias
  ids_subredes         = var.ids_subredes
  nombre               = var.nombre
  ambiente             = var.ambiente
  propietario          = var.propietario
  centro_costos        = var.centro_costos
  aplicacion           = var.aplicacion
  ids_grupos_seguridad = module.grupo_seguridad.ids_grupos_seguridad
  tamano_volumen       = var.tamano_volumen
  perfil_iam_instancia = module.iam.nombre_perfil_instancia
  nombre_secreto       = module.secretos.nombre_secreto
  repositorio_git      = var.repositorio_git
}

# Modulo de grupo de seguridad - reglas de firewall para la instancia
module "grupo_seguridad" {
  source      = "../modules/security-group"
  region      = var.region
  etiquetas   = var.etiquetas
  nombre      = var.nombre
  ambiente    = var.ambiente
  propietario = var.propietario
  centro_costos = var.centro_costos
  aplicacion  = var.aplicacion
  id_vpc      = var.id_vpc

  puerto_origen_ingreso_cidr  = var.puerto_origen_ingreso_cidr
  puerto_destino_ingreso_cidr = var.puerto_destino_ingreso_cidr
  protocolo_ingreso_cidr      = var.protocolo_ingreso_cidr
  bloque_cidr_ingreso         = var.bloque_cidr_ingreso
  descripcion_ingreso_cidr    = var.descripcion_ingreso_cidr
  crear_ingreso_cidr          = var.crear_ingreso_cidr

  puerto_origen_egreso_cidr  = var.puerto_origen_egreso_cidr
  puerto_destino_egreso_cidr = var.puerto_destino_egreso_cidr
  protocolo_egreso_cidr      = var.protocolo_egreso_cidr
  bloque_cidr_egreso         = var.bloque_cidr_egreso
  crear_egreso_cidr          = var.crear_egreso_cidr
}
