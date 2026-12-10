variable "aws_region" {
  description = "Región de AWS donde se aprovisiona la infraestructura del servicio de notificaciones."
  type        = string
  default     = "us-east-1"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z]{2}(-[a-z0-9]+)+-[0-9]$", var.aws_region))
    error_message = "aws_region debe ser un identificador válido de región de AWS, por ejemplo us-east-1."
  }
}

variable "project_name" {
  description = "Nombre corto del proyecto utilizado para nombrar y etiquetar los recursos."
  type        = string
  default     = "notification-service"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}[a-z0-9]$", var.project_name))
    error_message = "project_name debe tener entre 4 y 32 caracteres, comenzar con una letra y contener solo minúsculas, números y guiones."
  }
}

variable "environment" {
  description = "Ambiente de despliegue de la infraestructura."
  type        = string
  default     = "dev"
  nullable    = false

  validation {
    condition     = contains(["dev", "qa", "staging", "prod"], var.environment)
    error_message = "environment debe ser dev, qa, staging o prod."
  }
}

variable "vpc_cidr" {
  description = "Bloque CIDR IPv4 de la VPC que contiene las subredes públicas y privadas."
  type        = string
  default     = "10.0.0.0/16"
  nullable    = false

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr)) && can(cidrhost(var.vpc_cidr, 0))
    error_message = "vpc_cidr debe ser un bloque CIDR IPv4 válido, por ejemplo 10.0.0.0/16."
  }
}

variable "public_subnet_cidrs" {
  description = "Bloques CIDR de las subredes públicas; cada bloque se asigna a una zona de disponibilidad disponible."
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
  nullable    = false

  validation {
    condition     = length(var.public_subnet_cidrs) >= 2
    error_message = "Deben configurarse al menos dos subredes públicas para distribuir la red entre zonas de disponibilidad."
  }

  validation {
    condition     = alltrue([for cidr in var.public_subnet_cidrs : can(cidrnetmask(cidr)) && can(cidrhost(cidr, 0))])
    error_message = "Todos los elementos de public_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.public_subnet_cidrs) == length(distinct(var.public_subnet_cidrs))
    error_message = "public_subnet_cidrs no puede contener bloques CIDR duplicados."
  }
}

variable "private_subnet_cidrs" {
  description = "Bloques CIDR de las subredes privadas destinadas al cómputo del servicio."
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
  nullable    = false

  validation {
    condition     = length(var.private_subnet_cidrs) >= 2
    error_message = "Deben configurarse al menos dos subredes privadas para distribuir la red entre zonas de disponibilidad."
  }

  validation {
    condition     = alltrue([for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr)) && can(cidrhost(cidr, 0))])
    error_message = "Todos los elementos de private_subnet_cidrs deben ser bloques CIDR IPv4 válidos."
  }

  validation {
    condition     = length(var.private_subnet_cidrs) == length(distinct(var.private_subnet_cidrs))
    error_message = "private_subnet_cidrs no puede contener bloques CIDR duplicados."
  }
}

variable "availability_zone_count" {
  description = "Cantidad de zonas de disponibilidad que se seleccionan del resultado real del proveedor."
  type        = number
  default     = 2
  nullable    = false

  validation {
    condition     = var.availability_zone_count >= 2 && var.availability_zone_count <= 4 && floor(var.availability_zone_count) == var.availability_zone_count
    error_message = "availability_zone_count debe ser un número entero entre 2 y 4."
  }
}

variable "ami_id" {
  description = "AMI de Amazon Linux 2023 para arquitectura x86_64; debe reemplazarse por una AMI equivalente si se cambia de región."
  type        = string
  default     = "ami-0c101f26f147fa7fd"
  nullable    = false

  validation {
    condition     = can(regex("^ami-[a-z0-9]+$", var.ami_id))
    error_message = "ami_id debe ser un identificador válido de AMI con el formato ami-xxxxxxxxxxxxxxxxx."
  }
}

variable "instance_type" {
  description = "Tipo de instancia EC2 utilizada para ejecutar el cómputo del servicio de notificaciones."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]*\\.[a-z0-9]+$", var.instance_type))
    error_message = "instance_type debe tener un formato válido de tipo de instancia de AWS, por ejemplo t3.micro."
  }
}

variable "egress_rules" {
  description = "Reglas de salida del grupo de seguridad de cómputo; no se definen reglas de ingreso."
  type = list(object({
    description = string
    protocol    = string
    from_port   = number
    to_port     = number
    cidr_blocks = list(string)
  }))
  default = [
    {
      description = "Salida HTTPS para actualizaciones y comunicación cifrada con servicios externos"
      protocol    = "tcp"
      from_port   = 443
      to_port     = 443
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
  nullable = false

  validation {
    condition = alltrue([
      for rule in var.egress_rules :
      contains(["tcp", "udp"], rule.protocol) &&
      rule.from_port >= 0 &&
      rule.from_port <= 65535 &&
      floor(rule.from_port) == rule.from_port &&
      rule.to_port >= rule.from_port &&
      rule.to_port <= 65535 &&
      floor(rule.to_port) == rule.to_port &&
      length(rule.cidr_blocks) > 0 &&
      alltrue([for cidr in rule.cidr_blocks : can(cidrnetmask(cidr))])
    ])
    error_message = "Cada regla de egreso debe usar protocolo tcp o udp, puertos enteros válidos y al menos un CIDR IPv4 válido."
  }
}

variable "tags" {
  description = "Etiquetas comunes aplicadas a los recursos; se complementan con las etiquetas específicas de cada módulo."
  type        = map(string)
  default = {
    Project     = "notification-service"
    Environment = "dev"
    ManagedBy   = "Terraform"
  }
  nullable = false

  validation {
    condition = alltrue([
      for key, value in var.tags :
      length(trimspace(key)) > 0 && length(trimspace(value)) > 0
    ])
    error_message = "Las claves y los valores de tags deben ser cadenas no vacías."
  }
}