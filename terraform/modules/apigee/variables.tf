variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
}

variable "apigee_network_id" {
  description = "VPC network ID for Apigee"
  type        = string
}

variable "apigee_peering_range" {
  description = "Apigee peering IP range"
  type        = string
}

variable "apigee_support_range" {
  description = "Apigee support IP range"
  type        = string
}

variable "environment_name" {
  description = "Apigee environment name"
  type        = string
}

variable "apigee_hostname" {
  description = "Hostname for Apigee environment group"
  type        = string
}
