terraform {
  required_version = ">= 1.0"
}

provider "google" {
  project = var.project_id
  region  = var.region
}

provider "google-beta" {
  project = var.project_id
  region  = var.region
}

# Networking Module
module "networking" {
  source = "./modules/networking"

  project_id   = var.project_id
  region       = var.region
  network_name = var.network_name
}

# GKE Module
module "gke" {
  source = "./modules/gke"

  project_id         = var.project_id
  region             = var.region
  cluster_name       = var.cluster_name
  network_id         = module.networking.network_id
  subnet_id          = module.networking.subnet_id
  pods_ip_range_name = module.networking.pods_ip_range_name
  svcs_ip_range_name = module.networking.svcs_ip_range_name
}

# Apigee Module
module "apigee" {
  source = "./modules/apigee"

  project_id              = var.project_id
  region                  = var.region
  apigee_network_id       = module.networking.network_id
  apigee_peering_range    = module.networking.apigee_peering_range
  apigee_support_range    = module.networking.apigee_support_range
  environment_name        = var.environment_name
  apigee_hostname         = var.apigee_hostname
}
