variable "project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "gke-clusters-337413"
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "europe-west1"
}

variable "network_name" {
  description = "VPC Network name"
  type        = string
  default     = "apigee-gke-network"
}

variable "cluster_name" {
  description = "GKE Cluster name"
  type        = string
  default     = "apigee-gke-cluster"
}

variable "environment_name" {
  description = "Apigee environment name"
  type        = string
  default     = "dev"
}

variable "apigee_hostname" {
  description = "Hostname for Apigee environment group"
  type        = string
  default     = "api.example.com"
}
