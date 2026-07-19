# Grupo de seguridad para la instancia EC2
resource "aws_security_group" "sg_instancia" {
  name        = "${var.ambiente}-${var.aplicacion}"
  description = "Grupo de seguridad para la instancia"
  vpc_id      = var.id_vpc

  # Reglas de entrada por bloques CIDR
  dynamic "ingress" {
    for_each = var.crear_ingreso_cidr ? toset(range(length(var.puerto_origen_ingreso_cidr))) : []
    content {
      from_port   = var.puerto_origen_ingreso_cidr[ingress.key]
      to_port     = var.puerto_destino_ingreso_cidr[ingress.key]
      protocol    = var.protocolo_ingreso_cidr[ingress.key]
      cidr_blocks = var.bloque_cidr_ingreso
      description = var.descripcion_ingreso_cidr[ingress.key]
    }
  }

  # Reglas de salida por bloques CIDR
  dynamic "egress" {
    for_each = var.crear_egreso_cidr ? toset(range(length(var.puerto_origen_egreso_cidr))) : []
    content {
      from_port   = var.puerto_origen_egreso_cidr[egress.key]
      to_port     = var.puerto_destino_egreso_cidr[egress.key]
      protocol    = var.protocolo_egreso_cidr[egress.key]
      cidr_blocks = var.bloque_cidr_egreso
    }
  }

  tags = merge(
    {
      Name        = "${var.ambiente}-${var.aplicacion}"
      Environment = var.ambiente
      Owner       = var.propietario
      CostCenter  = var.centro_costos
      Application = var.aplicacion
    },
    var.etiquetas
  )
}
