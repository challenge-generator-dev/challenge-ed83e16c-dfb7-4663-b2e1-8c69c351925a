variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 asignado a la VPC del servicio de notificaciones. El prefijo debe permitir crear las subredes públicas y privadas definidas por el ambiente."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "El valor de vpc_cidr debe ser un bloque CIDR IPv4 válido, por ejemplo 10.0.0.0/16."
  }

  validation {
    condition = can(cidrnetmask(var.vpc_cidr)) ? (
      tonumber(split("/", var.vpc_cidr)[1]) >= 16 &&
      tonumber(split("/", var.vpc_cidr)[1]) <= 28
    ) : true
    error_message = "La VPC debe usar un prefijo IPv4 entre /16 y /28, compatible con los límites admitidos por AWS."
  }
}

variable "tags" {
  description = "Mapa de etiquetas comunes aplicado a la VPC. La raíz debe incluir Project, Environment y ManagedBy para mantener trazabilidad y gobierno de costos."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de la VPC no pueden tener claves ni valores vacíos."
  }

  validation {
    condition     = length(var.tags) <= 50
    error_message = "La VPC no puede recibir más de 50 etiquetas, que es el límite aplicable por recurso en AWS."
  }
}