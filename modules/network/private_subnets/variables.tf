variable "vpc_id" {
  description = "Identificador de la VPC donde se crearán las subredes privadas que aislarán el cómputo del servicio de notificaciones."
  type        = string
  nullable    = false

  validation {
    condition     = can(regex("^vpc-[0-9a-f]{8}([0-9a-f]{9})?$", var.vpc_id))
    error_message = "El identificador de la VPC debe tener un formato válido, por ejemplo vpc-01234567 o vpc-0123456789abcdef0."
  }
}

variable "availability_zones" {
  description = "Zonas de disponibilidad reales obtenidas desde AWS para distribuir las subredes privadas sin fijar nombres de zonas en el módulo."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.availability_zones) > 0
    error_message = "Debe proporcionarse al menos una zona de disponibilidad para crear las subredes privadas."
  }

  validation {
    condition     = length(var.availability_zones) == length(distinct(var.availability_zones))
    error_message = "La colección de zonas de disponibilidad no puede contener valores duplicados."
  }

  validation {
    condition = alltrue([
      for zone in var.availability_zones :
      can(regex("^[a-z0-9-]+[0-9][a-z]$", zone))
    ])
    error_message = "Cada zona debe tener un nombre válido de AWS, como us-east-1a o eu-west-1b."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR IPv4 de las subredes privadas. Cada bloque se asocia por posición con una zona disponible y debe pertenecer al direccionamiento de la VPC."
  type        = list(string)
  nullable    = false

  validation {
    condition     = length(var.private_subnet_cidrs) > 0
    error_message = "Debe definirse al menos un bloque CIDR para las subredes privadas."
  }

  validation {
    condition = alltrue([
      for cidr in var.private_subnet_cidrs :
      can(cidrnetmask(cidr))
    ])
    error_message = "Todos los elementos de private_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.private_subnet_cidrs) == length(distinct(var.private_subnet_cidrs))
    error_message = "Los bloques CIDR privados no pueden repetirse dentro de la misma VPC."
  }

  validation {
    condition     = length(var.private_subnet_cidrs) <= length(var.availability_zones)
    error_message = "La cantidad de subredes privadas no puede superar la cantidad de zonas de disponibilidad disponibles."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a cada subred privada para identificar el ambiente, el propietario lógico y la responsabilidad del módulo."
  type        = map(string)
  default     = {}
  nullable    = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las etiquetas de las subredes privadas no pueden tener claves ni valores vacíos."
  }
}