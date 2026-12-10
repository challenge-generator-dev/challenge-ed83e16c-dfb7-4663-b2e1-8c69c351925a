variable "region" {
  description = "Región de AWS usada para acotar la consulta de zonas de disponibilidad. Debe coincidir con la región configurada en el proveedor de la raíz."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}[a-z0-9-]*-[0-9]$", var.region))
    error_message = "La región debe tener un formato válido de AWS, por ejemplo us-east-1, eu-west-1 o us-gov-west-1."
  }

  validation {
    condition     = var.region == trimspace(var.region)
    error_message = "La región no puede contener espacios al inicio o al final."
  }
}