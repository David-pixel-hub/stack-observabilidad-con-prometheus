# Variables de la instancia EC2
region             = "us-west-2"
ami_id             = "ami-03fd0aa14bd102718"
tipo_instancia     = "t4g.micro"
nombre_llave       = "ProyectoDevOps"
cantidad_instancias = 1
tamano_volumen     = 20

# VPC y subredes
id_vpc     = "vpc-fcdcea84"
ids_subredes = ["subnet-2fdf7365"]

# Repositorio Git
repositorio_git = "https://github.com/David-pixel-hub/stack-observabilidad-con-prometheus"

# Etiquetas de la instancia
nombre      = "prometheus-stack"
propietario = "EdgarMauricio"
ambiente    = "dev"
centro_costos = "proyecto-monitoreo"
aplicacion  = "monitoreo"

# Variables de reglas de ingreso CIDR
crear_ingreso_cidr              = true
puerto_origen_ingreso_cidr      = [22, 80, 443, 9090, 9100, 9093, 3000]
puerto_destino_ingreso_cidr     = [22, 80, 443, 9090, 9100, 9093, 3000]
protocolo_ingreso_cidr          = ["tcp", "tcp", "tcp", "tcp", "tcp", "tcp", "tcp"]
bloque_cidr_ingreso             = ["0.0.0.0/0", "0.0.0.0/0", "0.0.0.0/0", "0.0.0.0/0", "0.0.0.0/0", "0.0.0.0/0", "0.0.0.0/0"]
descripcion_ingreso_cidr        = ["SSH", "HTTP", "HTTPS", "Prometheus", "Node-exporter", "Alertmanager", "Grafana"]

# Variables de reglas de egreso CIDR
crear_egreso_cidr          = true
puerto_origen_egreso_cidr  = [0]
puerto_destino_egreso_cidr = [0]
protocolo_egreso_cidr      = ["-1"]
bloque_cidr_egreso         = ["0.0.0.0/0"]
