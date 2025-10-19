output "organization_id" {
  description = "Apigee organization ID"
  value       = google_apigee_organization.org.id
}

output "environment_name" {
  description = "Apigee environment name"
  value       = google_apigee_environment.env.name
}

output "instance_id" {
  description = "Apigee instance ID"
  value       = google_apigee_instance.instance.id
}

output "apigee_hostname" {
  description = "Apigee runtime hostname"
  value       = var.apigee_hostname
}
