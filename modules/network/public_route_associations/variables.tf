# Asocia las subredes públicas con la tabla de rutas pública del módulo de red.
# El módulo recibe un mapa de identificadores para crear una asociación por subred
# sin conocer cuántas zonas de disponibilidad se aprovisionaron.

variable "route_table_id" {
  description = "Identificador de la tabla de rutas pública que se asociará a cada subred pública."
  type        = string
  nullable    = false

  validation {
    condition     = length(trimspace(var.route_table_id)) > 0
    error_message = "La tabla de rutas pública es obligatoria para asociar las subredes públicas."
  }
}

variable "public_subnet_ids" {
  description = "Mapa de subredes públicas, indexado por una clave estable de zona o CIDR, con el identificador de cada subred."
  type        = map(string)
  nullable    = false

  validation {
    condition     = alltrue([for subnet_id in values(var.public_subnet_ids) : length(trimspace(subnet_id)) > 0])
    error_message = "Cada subred pública del mapa debe tener un identificador no vacío."
  }
}