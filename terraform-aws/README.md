# Terraform - Infraestructura AWS

Modulos de Terraform para desplegar el stack de observabilidad en AWS.

## Despliegue

```bash
cd prometheus-stack/

terraform init
terraform plan --var-file=../vars/ec2.tfvars
terraform apply --var-file=../vars/ec2.tfvars
```

## Destruir

```bash
terraform destroy --var-file=../vars/ec2.tfvars
```

## Comandos utiles

```bash
terraform refresh   # Actualizar outputs
terraform show      # Mostrar estado actual
terraform fmt       # Formatear codigo
terraform validate  # Validar configuracion
```
