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
  name     = var.resource_group_name
  location = var.location
}

module "network" {
  source              = "git::https://github.com/SorliML/iac-ovninger.git//Modul5/modules/network?ref=network-v1.1.0"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location

  vnet_name   = "${var.kortnavn}-${var.project}-vnet"
  subnet_name = "${var.kortnavn}-${var.project}-subnet"
}

resource "random_password" "demo" {
  length  = 24
  special = true
}