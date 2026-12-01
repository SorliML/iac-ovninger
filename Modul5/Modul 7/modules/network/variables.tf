variable "location" {
  description = "Azure-region for ressursene"
  type        = string
  default     = "<din tillatte region>" # eller overstyr i terraform.tfvars
}

variable "resource_group_name" {
  description = "Navn på ressursgruppen"
  type        = string
}
variable "vnet_name" {
  type = string
}

variable "subnet_name" {
  type = string
}