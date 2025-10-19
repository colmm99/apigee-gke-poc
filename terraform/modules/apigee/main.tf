# Apigee Organization
resource "google_apigee_organization" "org" {
  analytics_region   = var.region
  project_id         = var.project_id
  authorized_network = var.apigee_network_id
  runtime_type       = "CLOUD"

  properties {
    property {
      name  = "features.hybrid.enabled"
      value = "false"
    }
  }

  depends_on = [
    google_service_networking_connection.apigee_vpc_connection,
  ]
}

# Service Networking Connection for Apigee
resource "google_service_networking_connection" "apigee_vpc_connection" {
  network                 = var.apigee_network_id
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [var.apigee_peering_range, var.apigee_support_range]
}

# Apigee Environment
resource "google_apigee_environment" "env" {
  org_id       = google_apigee_organization.org.id
  name         = var.environment_name
  description  = "Development environment"
  display_name = "Development"
}

# Apigee Instance
resource "google_apigee_instance" "instance" {
  name     = "${var.region}-instance"
  location = var.region
  org_id   = google_apigee_organization.org.id
}

# Apigee Instance Attachment
resource "google_apigee_instance_attachment" "attachment" {
  instance_id = google_apigee_instance.instance.id
  environment = google_apigee_environment.env.name
}

# Apigee Environment Group
resource "google_apigee_envgroup" "envgroup" {
  name      = "default-envgroup"
  hostnames = [var.apigee_hostname]
  org_id    = google_apigee_organization.org.id
}

# Apigee Environment Group Attachment
resource "google_apigee_envgroup_attachment" "envgroup_attachment" {
  envgroup_id = google_apigee_envgroup.envgroup.id
  environment = google_apigee_environment.env.name
}
