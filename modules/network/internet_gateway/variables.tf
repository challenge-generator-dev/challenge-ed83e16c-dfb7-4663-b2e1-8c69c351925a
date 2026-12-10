variable "vpc_id" {
  description = "Identificador de la VPC a la que se asocia el gateway de Internet. La asociación habilita la conectividad externa de las subredes públicas enrutadas."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas al gateway de Internet para identificar el proyecto, el ambiente y la herramienta que administra el recurso."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas del gateway de Internet no pueden tener claves ni valores vacíos."
  }

  validation {
    condition     = length(var.tags) <= 50
    error_message = "El gateway de Internet no puede recibir más de 50 etiquetas."
  }
}