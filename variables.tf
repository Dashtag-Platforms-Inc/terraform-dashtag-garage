variable "enabled" {
  type        = bool
  default     = true
  description = "Set to false to create no vehicles (the create-gate convention)."
}

variable "vehicles" {
  description = "Vehicles to create, keyed by a stable label. Each value mirrors the inputs of the vehicle module."
  type = map(object({
    make         = string
    model        = string
    year         = optional(number)
    trim         = optional(string)
    color        = optional(string)
    nickname     = optional(string)
    vin          = optional(string)
    mileage      = optional(number)
    description  = optional(string)
    for_sale     = optional(bool)
    listed_price = optional(number)

    create_standard_albums = optional(bool, true)
    albums = optional(map(object({
      name       = string
      sort_order = optional(number)
    })))
    maintenance = optional(map(object({
      service_type    = string
      service_name    = string
      description     = string
      performed_date  = string
      mileage         = number
      labor_cost      = optional(number)
      parts_cost      = optional(number)
      technician_name = optional(string)
      parts_used = optional(list(object({
        name        = string
        quantity    = number
        brand       = optional(string)
        part_number = optional(string)
        unit_price  = optional(number)
      })))
    })))
    modifications = optional(map(object({
      name                 = string
      description          = string
      installed_date       = string
      category             = optional(string)
      installed_at_mileage = optional(number)
      labor_cost           = optional(number)
      parts_cost           = optional(number)
    })))
  }))
  default = {}
}
