output "network_id" {
  description = "VPC network ID"
  value       = google_compute_network.vpc.id
}

output "network_name" {
  description = "VPC network name"
  value       = google_compute_network.vpc.name
}

output "subnet_id" {
  description = "GKE subnet ID"
  value       = google_compute_subnetwork.gke_subnet.id
}

output "pods_ip_range_name" {
  description = "Secondary IP range name for pods"
  value       = "pods"
}

output "svcs_ip_range_name" {
  description = "Secondary IP range name for services"
  value       = "services"
}

output "apigee_peering_range" {
  description = "Apigee peering IP range"
  value       = google_compute_global_address.apigee_peering_range.name
}

output "apigee_support_range" {
  description = "Apigee support IP range"
  value       = google_compute_global_address.apigee_support_range.name
}
