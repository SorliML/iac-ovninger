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
}

locals {
  name_prefix = "${var.kortnavn}-${var.project}"
}

resource "azurerm_resource_group" "main" {
  name     = "${var.kortnavn}-${var.project}-rg"
  location = var.location
}

module "stack" {
  source = "../../stacks"

  kortnavn            = var.kortnavn
  project             = var.project
  location            = var.location
  resource_group_name = azurerm_resource_group.main.name
}