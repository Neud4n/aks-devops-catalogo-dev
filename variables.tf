variable "team" {
  description = "Nombre del equipo"
  type        = string
}

variable "project" {
  description = "Nombre del proyecto"
  type        = string
}

variable "environment" {
  description = "Entorno (dev/staging/prod)"
  type        = string
}

variable "location" {
  description = "Región de Azure"
  type        = string
  default     = "eastus"
}

variable "node_vm_size" {
  description = "SKU del VM para los nodos del AKS"
  type        = string
  default     = "Standard_B2s"
}

variable "node_count" {
  description = "Número de nodos en el pool por defecto"
  type        = number
  default     = 1
}
