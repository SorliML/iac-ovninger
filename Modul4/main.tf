terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
  # subscription_id hentes fra ARM_SUBSCRIPTION_ID
}

resource "azurerm_resource_group" "rg" {
  name     = "${var.kortnavn}-${var.project}-rg"
  location = var.location

  tags = {
    student = var.kortnavn
    course  = "iac"
  }
}

module "network" {
  source = "./modules/network"

  kortnavn            = var.kortnavn
  project             = var.project
  location            = var.location
  resource_group_name = azurerm_resource_group.rg.name
}