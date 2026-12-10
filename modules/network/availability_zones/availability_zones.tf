variable "aws_region" {
  description = "Alias opcional de la región para mantener compatibilidad con el contrato de entrada del módulo."
  type        = string
  default     = null
  nullable    = true
}

locals {
  aws_region = var.aws_region != null ? var.aws_region : var.region
}

# TODO(reto): implementa este bloque
# data "aws_availability_zones" "available" {
# }