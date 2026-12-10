mock_provider "aws" {}

run "filtra_zonas_no_disponibles" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = "us-east-1"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = ["us-east-1a", "us-east-1b"]
      group_names = ["us-east-1", "us-east-1-wl1"]
      zone_ids    = ["use1-az1", "use1-az2"]
    }
  }

  assert {
    condition     = data.aws_availability_zones.available.state == "available"
    error_message = "La consulta debe limitarse a zonas en estado available."
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) == 2 &&
      contains(data.aws_availability_zones.available.names, "us-east-1a") &&
      contains(data.aws_availability_zones.available.names, "us-east-1b")
    )
    error_message = "La pieza debe exponer únicamente las zonas disponibles devueltas por AWS."
  }
}

run "no_inventa_zonas_en_regiones_pequenas" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = "sa-east-1"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = ["sa-east-1a"]
      group_names = ["sa-east-1", "sa-east-1-wl1"]
      zone_ids    = ["sae1-az1"]
    }
  }

  assert {
    condition = (
      length(data.aws_availability_zones.available.names) == 1 &&
      data.aws_availability_zones.available.names[0] == "sa-east-1a"
    )
    error_message = "La pieza debe conservar exactamente la única zona disponible y no completar nombres adicionales."
  }
}

run "rechaza_una_region_invalida" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = ""
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = ["us-east-1a"]
      group_names = ["us-east-1"]
      zone_ids    = ["use1-az1"]
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}

run "propaga_un_fallo_de_la_api_de_zonas" {
  command = plan

  module {
    source = "../../modules/network/availability_zones"
  }

  variables {
    region = "us-east-1"
  }

  override_data {
    target = data.aws_availability_zones.available
    values = {
      names       = []
      group_names = []
      zone_ids    = []
    }
  }

  expect_failures = [
    data.aws_availability_zones.available
  ]
}