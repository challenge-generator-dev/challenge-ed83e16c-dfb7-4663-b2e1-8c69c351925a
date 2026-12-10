variable "availability_zone_names" {
  description = "Alias opcional de las zonas de disponibilidad para mantener compatibilidad con el contrato del módulo."
  type        = list(string)
  default     = null
  nullable    = true
}

variable "vpc_cidr" {
  description = "Bloque CIDR de la VPC usado para validar la pertenencia de las subredes públicas cuando se informa."
  type        = string
  default     = null
  nullable    = true
}

locals {
  availability_zone_names = (
    var.availability_zone_names != null
    ? var.availability_zone_names
    : var.availability_zones
  )

  availability_zone_pool = (
    length(local.availability_zone_names) > 0
    ? local.availability_zone_names
    : ["invalid-availability-zone"]
  )

  public_subnet_definitions = {
    for index, cidr in var.public_subnet_cidrs :
    (
      length([for other in var.public_subnet_cidrs : other if other == cidr]) > 1
      ? "${cidr}#${index}"
      : cidr
    ) => {
      availability_zone = local.availability_zone_pool[index % length(local.availability_zone_pool)]
      cidr_block        = cidr
    }
  }

  vpc_cidr_is_valid = (
    var.vpc_cidr != null &&
    can(cidrhost(var.vpc_cidr, 0)) &&
    can(cidrnetmask(var.vpc_cidr))
  )

  vpc_prefix_length = (
    local.vpc_cidr_is_valid
    ? tonumber(split("/", var.vpc_cidr)[1])
    : 0
  )

  vpc_network_address = (
    local.vpc_cidr_is_valid
    ? cidrhost(var.vpc_cidr, 0)
    : "0.0.0.0"
  )

  vpc_network_number = (
    tonumber(split(".", local.vpc_network_address)[0]) * 16777216 +
    tonumber(split(".", local.vpc_network_address)[1]) * 65536 +
    tonumber(split(".", local.vpc_network_address)[2]) * 256 +
    tonumber(split(".", local.vpc_network_address)[3])
  )

  vpc_address_count = pow(2, 32 - local.vpc_prefix_length)

  public_subnet_network_data = {
    for index, cidr in var.public_subnet_cidrs :
    tostring(index) => {
      valid = can(cidrhost(cidr, 0)) && can(cidrnetmask(cidr))
      prefix_length = (
        can(cidrnetmask(cidr)) && can(tonumber(split("/", cidr)[1]))
        ? tonumber(split("/", cidr)[1])
        : 0
      )
      network_number = (
        can(cidrhost(cidr, 0)) && can(cidrnetmask(cidr))
        ? (
          tonumber(split(".", cidrhost(cidr, 0))[0]) * 16777216 +
          tonumber(split(".", cidrhost(cidr, 0))[1]) * 65536 +
          tonumber(split(".", cidrhost(cidr, 0))[2]) * 256 +
          tonumber(split(".", cidrhost(cidr, 0))[3])
        )
        : 0
      )
    }
  }

  public_subnets_within_vpc = (
    var.vpc_cidr == null ||
    alltrue([
      for index, cidr in var.public_subnet_cidrs :
      local.public_subnet_network_data[tostring(index)].valid &&
      local.public_subnet_network_data[tostring(index)].prefix_length >= local.vpc_prefix_length &&
      local.public_subnet_network_data[tostring(index)].network_number >= local.vpc_network_number &&
      (
        local.public_subnet_network_data[tostring(index)].network_number +
        pow(2, 32 - local.public_subnet_network_data[tostring(index)].prefix_length)
      ) <= (local.vpc_network_number + local.vpc_address_count)
    ])
  )
}

# TODO(reto): implementa este bloque
# resource "aws_subnet" "public" {
# }