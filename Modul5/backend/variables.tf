variable "kortnavn" {
  description = "Ditt unike kortnavn. Brukes som prefiks i alle ressursnavn."
  type        = string
  # Ingen default – dette MÅ settes bevisst av hver enkelt student

  validation {
    condition     = can(regex("^[a-z0-9]{3,8}$", var.kortnavn))
    error_message = "kortnavn må være 3-8 tegn og kun inneholde små bokstaver og tall."
  }
}

variable "location" {
  description = "Azure-region for ressursene"
  type        = string
  default     = "norwayeast" # eller overstyr i terraform.tfvars
}

variable "pipeline_principal_id" {
  description = "Object ID til service principal brukt av GitHub Actions"
  type        = string

  validation {
    condition     = can(regex("^[0-9a-fA-F-]{36}$", var.pipeline_principal_id))
    error_message = "pipeline_principal_id må være en gyldig GUID."
  }
}