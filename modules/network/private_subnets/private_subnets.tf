variable "availability_zone_names" {
  description = "Zonas inyectadas por la composición; si se omiten se usa availability_zones."
  type        = list(string)
  default     = null
  nullable    = true
}

locals {
  availability_zone_names = var.availability_zone_names != null ? var.availability_zone_names : var.availability_zones

  private_subnet_requests = [
    for index, cidr in var.private_subnet_cidrs : {
      cidr              = cidr
      availability_zone = try(local.availability_zone_names[index], null)
    }
  ]

  private_subnets_by_cidr = {
    for request in local.private_subnet_requests : request.cidr => request
  }

  private_subnet_cidrs_are_valid = alltrue([
    for cidr in var.private_subnet_cidrs : can(cidrnetmask(cidr))
  ])

  private_subnet_cidrs_are_unique = length(distinct(var.private_subnet_cidrs)) == length(var.private_subnet_cidrs)

  has_required_zone_capacity = length(local.availability_zone_names) >= length(var.private_subnet_cidrs)

  assigned_availability_zones = [
    for request in local.private_subnet_requests : request.availability_zone
    if request.availability_zone != null
  ]

  private_subnet_zones_are_unique = length(local.assigned_availability_zones) == length(distinct(local.assigned_availability_zones))
}

# TODO(reto): implementa este bloque
# resource "aws_subnet" "private" {
# }