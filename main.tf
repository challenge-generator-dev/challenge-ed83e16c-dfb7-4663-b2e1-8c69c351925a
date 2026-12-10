# Composición raíz del servicio de notificaciones.
# Este archivo solo cablea módulos: la lógica de cada recurso vive en su dueño.

locals {
  project_name = "pragma"
  environment  = "dev"

  vpc_cidr             = "10.0.0.0/16"
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

  common_tags = {
    Project     = local.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
  }
}

# Zonas de disponibilidad: la pieza p1 es la única dueña de la consulta.
module "availability_zones" {
  source = "./modules/network/availability_zones"
}

# VPC: la pieza p2 crea el recurso aws_vpc.
module "vpc" {
  source = "./modules/network/vpc"

  vpc_cidr = local.vpc_cidr
  tags     = local.common_tags
}

# Subredes públicas: la pieza p3 crea las subredes con for_each.
module "public_subnets" {
  source = "./modules/network/public_subnets"

  vpc_id              = module.vpc.vpc_id
  availability_zones  = module.availability_zones.availability_zone_names
  public_subnet_cidrs = local.public_subnet_cidrs
  tags                = local.common_tags
}

# Subredes privadas: la pieza p4 crea las subredes con for_each.
module "private_subnets" {
  source = "./modules/network/private_subnets"

  vpc_id               = module.vpc.vpc_id
  availability_zones   = module.availability_zones.availability_zone_names
  private_subnet_cidrs = local.private_subnet_cidrs
  tags                 = local.common_tags
}

# Internet gateway: la pieza p5 es dueña de aws_internet_gateway.
module "internet_gateway" {
  source = "./modules/network/internet_gateway"

  vpc_id = module.vpc.vpc_id
  tags   = local.common_tags
}

# Tabla de rutas pública: la pieza p6 es dueña de aws_route_table y la ruta 0.0.0.0/0.
module "public_route_table" {
  source = "./modules/network/public_route_table"

  vpc_id              = module.vpc.vpc_id
  internet_gateway_id = module.internet_gateway.internet_gateway_id
  tags                = local.common_tags
}

# Asociaciones de la tabla pública con cada subred pública.
module "public_route_associations" {
  source = "./modules/network/public_route_associations"

  route_table_id    = module.public_route_table.public_route_table_id
  public_subnet_ids = module.public_subnets.public_subnet_ids
}

# Imagen base del servicio de notificaciones (Amazon Linux 2023 x86_64).
data "aws_ami" "notifications" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# Instancia del servicio de notificaciones, ubicada en la primera subred privada.
resource "aws_instance" "notifications" {
  ami           = data.aws_ami.notifications.id
  instance_type = "t3.micro"
  subnet_id     = module.private_subnets.private_subnet_ids[0]

  tags = merge(local.common_tags, {
    Name = "${local.project_name}-${local.environment}-notifications"
  })
}

output "vpc_id" {
  description = "Identificador de la VPC base."
  value       = module.vpc.vpc_id
}

output "vpc_cidr_block" {
  description = "Bloque CIDR asignado a la VPC base."
  value       = module.vpc.vpc_cidr_block
}

output "public_subnet_ids" {
  description = "Identificadores de las subredes públicas."
  value       = module.public_subnets.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Identificadores de las subredes privadas."
  value       = module.private_subnets.private_subnet_ids
}

output "public_route_table_id" {
  description = "Identificador de la tabla de rutas pública."
  value       = module.public_route_table.public_route_table_id
}