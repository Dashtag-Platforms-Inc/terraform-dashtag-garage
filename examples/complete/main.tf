terraform {
  required_providers {
    dashtag = {
      source = "Dashtag-Platforms-Inc/dashtag"
    }
  }
}

# Token comes from the DASHTAG_API_TOKEN environment variable.
provider "dashtag" {}

module "garage" {
  source = "../../"

  vehicles = {
    supra = {
      make  = "Terraform"
      model = "Garage Example Supra"
      year  = 1998
      albums = {
        exterior = { name = "Exterior" }
      }
      modifications = {
        turbo = {
          name           = "Single turbo"
          description    = "EFR"
          installed_date = "2026-05-01"
        }
      }
    }
    daily = {
      make                   = "Terraform"
      model                  = "Garage Example Daily"
      year                   = 2024
      create_standard_albums = false
    }
  }
}

output "vehicle_ids" {
  value = module.garage.vehicle_ids
}
