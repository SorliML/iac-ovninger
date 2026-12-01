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

module "network" {
  source = "../modules/network"

  resource_group_name = var.resource_group_name
  location            = var.location

  vnet_name   = "${var.kortnavn}-${var.project}-vnet"
  subnet_name = "${var.kortnavn}-${var.project}-subnet"
}

resource "random_password" "demo" {
  length  = 24
  special = true
}