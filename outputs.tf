output "vehicle_ids" {
  description = "Map of vehicle label to its created vehicle ID."
  value       = { for k, v in module.vehicle : k => v.vehicle_id }
}

output "vehicles" {
  description = "Per-vehicle module outputs (vehicle, album_ids, maintenance_ids, modification_ids), keyed by label."
  value       = module.vehicle
}
