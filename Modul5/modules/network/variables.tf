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

# tflint-ignore: terraform_unused_declarations
variable "project" {
  type        = string
  description = "Prefiks i ressursnavnene, f.eks. tim84-iac."

  validation {
    condition     = can(regex("^[a-z0-9-]{3,20}$", var.project))
    error_message = "project kan bare inneholde små bokstaver, tall og bindestrek (3-20 tegn)"
  }
}
variable "ssh_source_prefix" {
  type        = string
  description = "Hvor SSH (port 22) er tillatt fra. Aldri \"*\"."
  default     = "VirtualNetwork"
}