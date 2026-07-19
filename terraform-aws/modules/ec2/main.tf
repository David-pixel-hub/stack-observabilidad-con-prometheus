resource "aws_instance" "instancia_ec2" {
  ami                  = var.ami_id
  instance_type        = var.tipo_instancia
  key_name             = var.nombre_llave
  count                = var.cantidad_instancias
  iam_instance_profile = var.perfil_iam_instancia
  user_data            = base64encode(templatefile("${path.module}/user-data.sh", {
    nombre_secreto = var.nombre_secreto
    region_aws     = var.region
    repositorio_git = var.repositorio_git
  }))

  root_block_device {
    volume_size = var.tamano_volumen # Tamano en GB
    volume_type = "gp2"             # Tipo de volumen EBS
  }

  vpc_security_group_ids = var.ids_grupos_seguridad

  subnet_id = element(var.ids_subredes, count.index % length(var.ids_subredes))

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
