# Stack de Observabilidad con Prometheus

![Diagrama de Arquitectura](imagenes/diagrama.png)

Stack de monitoreo basado en Prometheus, desplegado con Docker Compose e infraestructura automatizada con Terraform en AWS.

El enfoque de este proyecto es la observabilidad: recoleccion de metricas, visualizacion en dashboards y alertas automaticas. Los puntos de mejora en otras areas (seguridad, alta disponibilidad, etc.) estan identificados y documentados con su respectiva solucion en la seccion de mejoras.


## Flujo de Despliegue

```mermaid
flowchart LR
    A[terraform apply] --> B[Referencia a<br/>Secrets Manager]
    A --> C[IAM Role<br/>Permisos lectura secreto]
    A --> D[Security Group<br/>Puertos abiertos]
    A --> E[EC2 + Instance Profile]

    E --> F[user-data.sh]
    F --> G[Instalar Docker]
    F --> H[Clonar repositorio]
    F --> I[Obtener secretos<br/>de Secrets Manager]
    I --> J[Generar alertmanager.yml]
    J --> K[docker-compose up]
```

## Componentes

| Componente | Puerto | Funcion |
|------------|--------|---------|
| Prometheus | 9090 | Recoleccion y almacenamiento de metricas |
| Grafana | 3000 | Visualizacion con dashboards |
| Node Exporter | 9100 | Exporta metricas del sistema operativo |
| Alertmanager | 9093 | Gestion y envio de alertas |

## Alertas Configuradas

| Alerta | Condicion | Severidad |
|--------|-----------|-----------|
| InstanciaInactiva | Servicio no responde por 1 min | critical |
| UsoCpuAlto | CPU > 90% por 5 min | warning |
| UsoMemoriaAlto | RAM > 90% por 1 min | warning |
| UsoAlmacenamientoAlto | Disco > 90% por 1 min | warning |

## Estructura del Proyecto

```
stack-observabilidad-con-prometheus/
├── alertmanager/
│   └── alertmanager.yml          # Configuracion de notificaciones (placeholders)
├── prometheus/
│   ├── prometheus.yml            # Configuracion principal de Prometheus
│   ├── alertrules.yml            # Reglas de alertas
│   └── targets.json              # Targets de scraping
├── terraform-aws/
│   ├── modules/
│   │   ├── ec2/                  # Modulo de instancia EC2
│   │   ├── iam/                  # Modulo de roles y permisos
│   │   ├── secrets/              # Modulo de referencia a Secrets Manager
│   │   └── security-group/       # Modulo de grupo de seguridad
│   ├── prometheus-stack/         # Configuracion principal de Terraform
│   └── vars/
│       └── ec2.tfvars            # Variables de infraestructura
├── docker-compose.yml            # Definicion de servicios
├── .gitignore
└── README.md
```

## Gestion de Secretos

```mermaid
flowchart LR
    subgraph Paso Previo
        Admin[Administrador] -->|crea secreto manualmente| SM[Secrets Manager]
    end

    subgraph Terraform
        TF[terraform apply] -->|referencia ARN del secreto| IAM[IAM Policy]
    end

    subgraph Runtime
        EC2[Instancia EC2] -->|lee credenciales via IAM Role| SM
    end
```

El secreto se crea manualmente una sola vez antes de ejecutar Terraform. Terraform nunca toca el valor del secreto, solo referencia su nombre para asignar permisos al IAM Role de la EC2.

## Requisitos

- Cuenta de AWS con permisos para EC2, IAM, Secrets Manager
- AWS CLI configurado localmente
- Terraform instalado
- Docker y Docker Compose (para ejecucion local)
- Secreto creado previamente en AWS Secrets Manager

## Despliegue en AWS

### Configuracion inicial (una sola vez)

Crear el secreto en Secrets Manager:

```bash
aws secretsmanager create-secret \
  --name prometheus-alertmanager-credentials \
  --secret-string '{"email_to":"tu@gmail.com","email_from":"tu@gmail.com","email_username":"tu@gmail.com","email_password":"tu-app-password"}'
```

### Desplegar infraestructura

```bash
cd terraform-aws/prometheus-stack

terraform init
terraform plan --var-file=../vars/ec2.tfvars
terraform apply --var-file=../vars/ec2.tfvars
```

## Ejecucion Local

```bash
# Editar alertmanager/alertmanager.yml reemplazando los PLACEHOLDER con credenciales reales
# Luego levantar el stack
docker-compose up -d
```

Acceso:
- Prometheus: http://localhost:9090
- Grafana: http://localhost:3000 (usuario: admin / contrasena: admin)
- Alertmanager: http://localhost:9093

## Validar el Stack

Despues de levantar los servicios, verificar que Prometheus esta scrapeando correctamente:

1. Acceder a Prometheus en `http://<ip>:9090`
2. Ir a **Status → Targets**
3. Confirmar que todos los targets aparecen con estado `UP`

![Targets de Prometheus](imagenes/prometheus-targets.png)

Tambien se puede ejecutar una consulta PromQL basica para confirmar que hay metricas disponibles:

```promql
avg by (instance,mode) (irate(node_cpu_seconds_total{mode!='idle'}[1m]))
```

![Consulta PromQL](imagenes/prometheus-promql.png)

## Configurar Grafana

### Agregar Prometheus como Data Source

1. Acceder a Grafana en `http://<ip>:3000` (usuario: `admin` / contrasena: `admin`)
2. Ir a **Connections → Add new connection → Prometheus**
3. En el campo URL ingresar: `http://prometheus:9090` (nombre del servicio en Docker Compose)
4. Click en **Save & Test** para confirmar la conexion

![Datasource de Prometheus en Grafana](imagenes/grafana-datasource.png)

### Importar Dashboard de Node Exporter

1. Ir a **Dashboards → Create Dashboard → Import Dashboard**
2. Ingresar el ID `1860` (Node Exporter Full) y click en **Load**
3. Seleccionar el datasource de Prometheus configurado
4. Click en **Import**

![Dashboard de Node Exporter](imagenes/grafana-dashboard.png)

El dashboard muestra metricas del sistema como CPU, memoria, disco y red en tiempo real.

## Simular Alertas (en EC2 via SSH)

```bash
# Saturar CPU y disco para disparar alertas
dd if=/dev/zero of=testfile_16GB bs=1M count=16384; openssl speed -multi $(nproc --all) &

# Revertir cambios
rm testfile_16GB && kill $(pgrep openssl)
```

### Ejemplo de Notificacion por Email

Cuando las alertas se disparan, Alertmanager envia una notificacion por correo electronico como la siguiente:

![Ejemplo de email de alerta](imagenes/alertmanager-email.png)

## Destruir Infraestructura

```bash
terraform destroy --var-file=../vars/ec2.tfvars
```

## Mejoras Identificadas

El enfoque de este proyecto es la observabilidad. Las siguientes areas tienen oportunidades de mejora identificadas con su solucion correspondiente:

| Area | Implementacion actual | Como implementar la mejora |
|------|----------------------|----------------------|
| Rotacion de secretos | Manual | Configurar rotacion automatica en Secrets Manager con Lambda |
| Inyeccion de secretos | sed en user-data (una vez al arrancar) | Cron job que re-lea el secreto y recargue Alertmanager via `/-/reload` |
| Terraform state | Local | Migrar a HCP Terraform para estado remoto, locking nativo, colaboracion en equipo, y ejecucion remota de planes |
| Acceso a puertos | 0.0.0.0/0 en todos los puertos | Restringir acceso por IP de origen o implementar acceso via VPN/bastion host |
| HTTPS | No configurado | Agregar Nginx como reverse proxy con certificados TLS via Let's Encrypt o AWS Certificate Manager |
| Alta disponibilidad | Instancia unica | Desplegar en Multi-AZ con Auto Scaling Group y balanceador de carga |
| Backups de metricas | Sin backups | Configurar Thanos o Cortex para almacenamiento de largo plazo, o snapshots EBS automaticos |