mock_provider "aws" {
  mock_data "aws_availability_zones" {
    defaults = {
      names = ["us-east-1a", "us-east-1b", "us-east-1c"]
    }
  }
}

run "Crea una VPC con DNS y etiquetas" {
  command = plan

  module {
    source = "../../modules/network/vpc"
  }

  variables {
    vpc_cidr = "10.20.0.0/16"
    tags = {
      Environment = "test"
      Service     = "notifications"
    }
  }

  assert {
    condition = (
      aws_vpc.this.cidr_block == "10.20.0.0/16" &&
      aws_vpc.this.enable_dns_support &&
      aws_vpc.this.enable_dns_hostnames
    )
    error_message = "La VPC debe usar el CIDR solicitado y habilitar DNS support y DNS hostnames."
  }

  assert {
    condition = (
      aws_vpc.this.tags["Environment"] == "test" &&
      aws_vpc.this.tags["Service"] == "notifications"
    )
    error_message = "La VPC debe conservar las etiquetas de entorno y servicio recibidas."
  }
}

run "Rechaza un CIDR de VPC inválido" {
  command = plan

  module {
    source = "../../modules/network/vpc"
  }

  variables {
    vpc_cidr = "10.20.0.0/33"
  }

  expect_failures = [aws_vpc.this]
}

run "Distribuye subredes públicas por zona" {
  command = plan

  module {
    source = "../../modules/network/public_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    vpc_cidr                = "10.20.0.0/16"
    availability_zones      = ["us-east-1a", "us-east-1b"]
    availability_zone_names = ["us-east-1a", "us-east-1b"]
    public_subnet_cidrs     = ["10.20.1.0/24", "10.20.2.0/24"]
  }

  assert {
    condition     = length(aws_subnet.public) == 2
    error_message = "Deben planificarse dos subredes públicas."
  }

  assert {
    condition = alltrue([
      for subnet in values(aws_subnet.public) :
      subnet.vpc_id == "vpc-0123456789abcdef0" && subnet.map_public_ip_on_launch
    ])
    error_message = "Cada subred pública debe pertenecer a la VPC inyectada y asignar IP pública al lanzar."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.public) : subnet.availability_zone
    ]) == toset(["us-east-1a", "us-east-1b"])
    error_message = "Las subredes públicas deben distribuirse una por cada zona disponible."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.public) : subnet.cidr_block
    ]) == toset(["10.20.1.0/24", "10.20.2.0/24"])
    error_message = "Cada subred pública debe conservar el CIDR solicitado."
  }
}

run "Rechaza CIDR públicos inválidos o duplicados" {
  command = plan

  module {
    source = "../../modules/network/public_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    vpc_cidr                = "10.20.0.0/16"
    availability_zones      = ["us-east-1a", "us-east-1b"]
    availability_zone_names = ["us-east-1a", "us-east-1b"]
    public_subnet_cidrs     = ["10.20.1.0/24", "192.168.1.0/24"]
  }

  expect_failures = [aws_subnet.public]
}

run "Crea subredes privadas sin exposición pública" {
  command = plan

  module {
    source = "../../modules/network/private_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    availability_zones      = ["us-east-1a", "us-east-1b"]
    availability_zone_names = ["us-east-1a", "us-east-1b"]
    private_subnet_cidrs    = ["10.20.11.0/24", "10.20.12.0/24"]
  }

  assert {
    condition     = length(aws_subnet.private) == 2
    error_message = "Deben planificarse dos subredes privadas."
  }

  assert {
    condition = alltrue([
      for subnet in values(aws_subnet.private) :
      subnet.vpc_id == "vpc-0123456789abcdef0" && !subnet.map_public_ip_on_launch
    ])
    error_message = "Las subredes privadas deben pertenecer a la VPC y tener deshabilitada la IP pública automática."
  }

  assert {
    condition = toset([
      for subnet in values(aws_subnet.private) : subnet.cidr_block
    ]) == toset(["10.20.11.0/24", "10.20.12.0/24"])
    error_message = "Las subredes privadas deben usar exactamente los CIDR solicitados."
  }
}

run "Falla si no hay suficientes zonas para las subredes privadas" {
  command = plan

  module {
    source = "../../modules/network/private_subnets"
  }

  variables {
    vpc_id                  = "vpc-0123456789abcdef0"
    availability_zones      = ["us-east-1a"]
    availability_zone_names = ["us-east-1a"]
    private_subnet_cidrs    = ["10.20.11.0/24", "10.20.12.0/24"]
  }

  expect_failures = [aws_subnet.private]
}

run "Adjunta el gateway de Internet a la VPC" {
  command = plan

  module {
    source = "../../modules/network/internet_gateway"
  }

  variables {
    vpc_id = "vpc-0123456789abcdef0"
    tags = {
      Environment = "test"
      Service     = "notifications"
    }
  }

  assert {
    condition     = aws_internet_gateway.this.vpc_id == "vpc-0123456789abcdef0"
    error_message = "El gateway de Internet debe quedar asociado a la VPC inyectada."
  }

  assert {
    condition = (
      aws_internet_gateway.this.tags["Environment"] == "test" &&
      aws_internet_gateway.this.tags["Service"] == "notifications"
    )
    error_message = "El gateway de Internet debe recibir las etiquetas del servicio."
  }
}

run "Enruta la salida pública por el gateway" {
  command = plan

  module {
    source = "../../modules/network/public_route_table"
  }

  variables {
    vpc_id              = "vpc-0123456789abcdef0"
    internet_gateway_id = "igw-0123456789abcdef0"
  }

  assert {
    condition     = aws_route_table.public.vpc_id == "vpc-0123456789abcdef0"
    error_message = "La tabla pública debe pertenecer a la VPC inyectada."
  }

  assert {
    condition     = length(aws_route_table.public.route) == 1
    error_message = "La tabla pública solo debe declarar la ruta IPv4 por defecto."
  }

  assert {
    condition = length([
      for route in aws_route_table.public.route : route
      if route.cidr_block == "0.0.0.0/0" && route.gateway_id == "igw-0123456789abcdef0"
    ]) == 1
    error_message = "La ruta 0.0.0.0/0 debe apuntar al gateway de Internet inyectado y no debe haber rutas privadas adicionales."
  }
}