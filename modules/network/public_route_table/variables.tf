variable "vpc_id" {
  description = "Identificador de la VPC donde se crea la tabla de rutas pública y donde se registran sus asociaciones con las subredes correspondientes."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "internet_gateway_id" {
  description = "Identificador del gateway de Internet usado como destino de la ruta predeterminada IPv4 para el tráfico saliente de las subredes públicas."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^igw-[0-9a-f]{8}([0-9a-f]{9})?$", var.internet_gateway_id))
    error_message = "El identificador del gateway debe tener un formato válido, por ejemplo igw-01234567 o igw-0123456789abcdef0."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a la tabla de rutas pública para relacionar el recurso con el servicio, el ambiente y la administración mediante Terraform."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de la tabla de rutas pública no pueden tener claves ni valores vacíos."
  }

  validation {
    condition     = length(var.tags) <= 50
    error_message = "La tabla de rutas pública no puede recibir más de 50 etiquetas."
  }
}