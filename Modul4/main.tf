terraform {
  required_version = ">= 1.16.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 5.4"
    }
  }

  backend "azurerm" {}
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
