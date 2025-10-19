variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "cluster_name" {
  description = "GKE Cluster name"
  type        = string
}

variable "network_id" {
  description = "VPC network ID"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID for GKE"
  type        = string
}

variable "pods_ip_range_name" {
  description = "Secondary IP range name for pods"
  type        = string
}

variable "svcs_ip_range_name" {
  description = "Secondary IP range name for services"
  type        = string
}
