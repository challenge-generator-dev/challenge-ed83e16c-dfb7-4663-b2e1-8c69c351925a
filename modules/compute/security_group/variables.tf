# Security group del cómputo del servicio de notificaciones.
# El módulo no abre ingreso: la instancia solo necesita egreso HTTPS hacia el CIDR autorizado.

variable "vpc_id" {
  description = "Identificador de la VPC donde se crea el security group del cómputo."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.vpc_id)) > 0
    error_message = "La VPC es obligatoria: el security group debe pertenecer a la red del reto."
  }
}

variable "https_egress_cidr" {
  description = "Bloque CIDR autorizado para el egreso HTTPS de la instancia. Ajústalo al rango corporativo cuando el servicio no requiera salida a Internet."
  type        = string
  default     = "0.0.0.0/0"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.https_egress_cidr))
    error_message = "El CIDR de egreso HTTPS debe ser un bloque IPv4 válido en notación CIDR, por ejemplo 10.0.0.0/16."
  }
}

variable "tags" {
  description = "Etiquetas comunes que se aplican al security group junto con el nombre específico del recurso."
  type        = map(string)
  default     = {}
  nullable    = false
}