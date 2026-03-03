# AKS Cluster - devops / catalogo / dev

Este repositorio contiene la configuración Terraform para provisionar un clúster Azure Kubernetes Service (AKS) pequeño para el equipo de **devops**, proyecto **catalogo**, en el entorno **dev**.

## Variables principales
- `team`: devops
- `project`: catalogo
- `environment`: dev
- `location`: eastus
- `node_vm_size`: Standard_B2s
- `node_count`: 1

## Uso rápido
```bash
terraform init
terraform plan -var='team=devops' -var='project=catalogo' -var='environment=dev'
terraform apply -auto-approve -var='team=devops' -var='project=catalogo' -var='environment=dev'
```

Los recursos creados estarán etiquetados con los tags comunes para facilitar la facturación.
