# Infraestructura de BiflowGO

Terraform que crea en DigitalOcean una VPC (`biflowgo-vpc`) y un clúster de Kubernetes (`biflowgo-lab`).

## Requisitos

- Terraform 1.7 o superior.
- Un token de la API de DigitalOcean con permisos de lectura y escritura.
- `kubectl` y [`doctl`](https://docs.digitalocean.com/reference/doctl/how-to/install/) para conectarse al clúster.

## Crear la infraestructura

Ejecuta todos los comandos desde la raíz de este repositorio y en la misma terminal.

> `apply` crea recursos que DigitalOcean cobra mientras existan.

1. Carga el token

   ```bash
   read -rsp "Token de DigitalOcean: " TF_VAR_do_api_token && export TF_VAR_do_api_token
   ```

2. Descarga el proveedor

   ```bash
   terraform -chdir=terraform init
   ```

3. Selecciona el workspace `dev`, que guarda el estado de este ambiente(Se crea si no existe)

   ```bash
   terraform -chdir=terraform workspace select -or-create dev
   ```

4. Ejecuta la planificacion

   ```bash
   terraform -chdir=terraform validate
   terraform -chdir=terraform plan -var-file=envs/dev.tfvars
   ```

5. Aplica. Terraform muestra el plan otra vez y espera que escribas `yes`:

   ```bash
   terraform -chdir=terraform apply -var-file=envs/dev.tfvars
   ```

