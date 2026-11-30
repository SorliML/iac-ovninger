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