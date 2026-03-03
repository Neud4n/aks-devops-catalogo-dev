terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>3.0"
    }
  }
}

provider "azurerm" {
  features {}
}

variable "team" {}
variable "project" {}
variable "environment" {}
variable "location" { default = "eastus" }
variable "node_vm_size" { default = "Standard_B2s" }
variable "node_count" { default = 1 }

resource "azurerm_resource_group" "rg" {
  name     = "rg-${var.team}-${var.project}-${var.environment}"
  location = var.location
  tags = {
    environment = var.environment
    team        = var.team
    project     = var.project
    cost_center = "1234"
  }
}

resource "azurerm_kubernetes_cluster" "aks" {
  name                = "aks-${var.team}-${var.project}-${var.environment}"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  dns_prefix          = "k8s-${var.team}-${var.project}"

  default_node_pool {
    name       = "nodepool"
    node_count = var.node_count
    vm_size    = var.node_vm_size
    vnet_subnet_id = null
  }

  identity {
    type = "SystemAssigned"
  }

  tags = {
    environment = var.environment
    team        = var.team
    project     = var.project
    cost_center = "1234"
  }
}
