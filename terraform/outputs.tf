output "gke_cluster_name" {
  description = "GKE cluster name"
  value       = module.gke.cluster_name
}

output "gke_cluster_endpoint" {
  description = "GKE cluster endpoint"
  value       = module.gke.cluster_endpoint
  sensitive   = true
}

output "network_name" {
  description = "VPC network name"
  value       = module.networking.network_name
}

output "apigee_organization" {
  description = "Apigee organization ID"
  value       = module.apigee.organization_id
}

output "apigee_environment" {
  description = "Apigee environment name"
  value       = module.apigee.environment_name
}

output "apigee_hostname" {
  description = "Apigee runtime hostname"
  value       = module.apigee.apigee_hostname
}

output "get_cluster_credentials_command" {
  description = "Command to get GKE cluster credentials"
  value       = "gcloud container clusters get-credentials ${module.gke.cluster_name} --region ${var.region} --project ${var.project_id}"
}
