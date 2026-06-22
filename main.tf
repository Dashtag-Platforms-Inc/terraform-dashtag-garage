module "vehicle" {
  source   = "Dashtag-Platforms-Inc/vehicle/dashtag"
  version  = "~> 0.1"
  for_each = var.enabled ? var.vehicles : {}

  make         = each.value.make
  model        = each.value.model
  year         = each.value.year
  trim         = each.value.trim
  color        = each.value.color
  nickname     = each.value.nickname
  vin          = each.value.vin
  mileage      = each.value.mileage
  description  = each.value.description
  for_sale     = each.value.for_sale
  listed_price = each.value.listed_price

  create_standard_albums = each.value.create_standard_albums
  albums                 = each.value.albums
  maintenance            = each.value.maintenance
  modifications          = each.value.modifications
}
