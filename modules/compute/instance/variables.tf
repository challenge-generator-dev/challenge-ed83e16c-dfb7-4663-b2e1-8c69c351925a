# Contrato del módulo de cómputo: AMI, tipo de instancia y su lista aprobada,
# subred privada, security group y etiquetas. La instancia se crea sin IP pública
# y con IMDSv2 obligatorio; esos controles viven en el recurso, no en las entradas.

variable "ami_id" {
  description = "Identificador de la AMI aprobada para el servicio de notificaciones. La raíz la inyecta por ambiente para evitar imágenes obsoletas."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.ami_id == null || length(trimspace(var.ami_id)) > 0
    error_message = "Si se declara una AMI debe ser un identificador no vacío; usa null para delegar la resolución a la raíz."
  }
}

variable "instance_type" {
  description = "Tipo de instancia solicitado para el cómputo. Debe pertenecer a la lista aprobada por costo y capacidad."
  type        = string
  default     = "t3.micro"
  nullable    = false

  validation {
    condition     = contains(var.allowed_instance_types, var.instance_type)
    error_message = "El tipo de instancia debe estar incluido en allowed_instance_types."
  }
}

variable "allowed_instance_types" {
  description = "Lista de tipos de instancia autorizados para este servicio. Permite endurecer el gobierno sin modificar el módulo."
  type        = list(string)
  default     = ["t2.micro", "t2.small", "t3.micro", "t3.small", "t3.medium"]
  nullable    = false

  validation {
    condition     = length(var.allowed_instance_types) > 0 && alltrue([for instance_type in var.allowed_instance_types : length(trimspace(instance_type)) > 0])
    error_message = "La lista aprobada debe contener al menos un tipo de instancia y ningún elemento vacío."
  }
}

variable "subnet_id" {
  description = "Subred privada donde se ubica la instancia. No se asigna IP pública ni se usan subredes de borde."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.subnet_id == null || length(trimspace(var.subnet_id)) > 0
    error_message = "Si se declara una subred privada debe ser un identificador no vacío."
  }
}

variable "security_group_id" {
  description = "Security group aplicado a la instancia. Debe ser el grupo sin reglas de ingreso creado para el cómputo."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.security_group_id == null || length(trimspace(var.security_group_id)) > 0
    error_message = "Si se declara un security group debe ser un identificador no vacío."
  }
}

variable "tags" {
  description = "Etiquetas comunes del servicio que se combinan con el Name de la instancia y del volumen raíz."
  type        = map(string)
  default     = {}
  nullable    = false
}