# terraform-dashtag-garage

A Terraform module that manages a whole **garage** — a map of vehicles, each with
its albums, maintenance, and modifications — by fanning out over the
[`vehicle`](https://registry.terraform.io/modules/Dashtag-Platforms-Inc/vehicle/dashtag)
module. The map key is a stable label, so adding or removing one vehicle never
churns the others.

## Usage

```hcl
module "garage" {
  source  = "Dashtag-Platforms-Inc/garage/dashtag"
  version = "~> 0.1"

  vehicles = {
    supra = {
      make  = "Toyota"
      model = "Supra"
      year  = 1998
      modifications = {
        turbo = {
          name           = "Single turbo conversion"
          description     = "BorgWarner EFR"
          installed_date = "2026-05-01"
        }
      }
    }
    daily = {
      make                   = "Honda"
      model                  = "Civic"
      year                   = 2022
      create_standard_albums = false
    }
  }
}
```

See [`examples/complete`](./examples/complete) for a runnable example.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.5 |
| <a name="requirement_dashtag"></a> [dashtag](#requirement\_dashtag) | >= 0.1.0, < 1.0.0 |

## Providers

No providers.

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_enabled"></a> [enabled](#input\_enabled) | Set to false to create no vehicles (the create-gate convention). | `bool` | `true` | no |
| <a name="input_vehicles"></a> [vehicles](#input\_vehicles) | Vehicles to create, keyed by a stable label. Each value mirrors the inputs of the vehicle module. | <pre>map(object({<br/>    make         = string<br/>    model        = string<br/>    year         = optional(number)<br/>    trim         = optional(string)<br/>    color        = optional(string)<br/>    nickname     = optional(string)<br/>    vin          = optional(string)<br/>    mileage      = optional(number)<br/>    description  = optional(string)<br/>    for_sale     = optional(bool)<br/>    listed_price = optional(number)<br/><br/>    create_standard_albums = optional(bool, true)<br/>    albums = optional(map(object({<br/>      name       = string<br/>      sort_order = optional(number)<br/>    })))<br/>    maintenance = optional(map(object({<br/>      service_type    = string<br/>      service_name    = string<br/>      description     = string<br/>      performed_date  = string<br/>      mileage         = number<br/>      labor_cost      = optional(number)<br/>      parts_cost      = optional(number)<br/>      technician_name = optional(string)<br/>      parts_used = optional(list(object({<br/>        name        = string<br/>        quantity    = number<br/>        brand       = optional(string)<br/>        part_number = optional(string)<br/>        unit_price  = optional(number)<br/>      })))<br/>    })))<br/>    modifications = optional(map(object({<br/>      name                 = string<br/>      description          = string<br/>      installed_date       = string<br/>      category             = optional(string)<br/>      installed_at_mileage = optional(number)<br/>      labor_cost           = optional(number)<br/>      parts_cost           = optional(number)<br/>    })))<br/>  }))</pre> | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| <a name="output_vehicle_ids"></a> [vehicle\_ids](#output\_vehicle\_ids) | Map of vehicle label to its created vehicle ID. |
| <a name="output_vehicles"></a> [vehicles](#output\_vehicles) | Per-vehicle module outputs (vehicle, album\_ids, maintenance\_ids, modification\_ids), keyed by label. |
<!-- END_TF_DOCS -->

## Testing

```bash
make validate                      # terraform fmt + validate
DASHTAG_API_TOKEN=dt_… make test   # Terratest: real apply + destroy
```

## License

[Apache 2.0](./LICENSE).
