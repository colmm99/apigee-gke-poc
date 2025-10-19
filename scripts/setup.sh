#!/bin/bash

# Apigee X + GKE POC Setup Script
# This script enables required GCP APIs for the project

set -e

PROJECT_ID="gke-clusters-337413"
REGION="europe-west1"

echo "=================================="
echo "Apigee X + GKE POC Setup"
echo "=================================="
echo "Project: $PROJECT_ID"
echo "Region: $REGION"
echo ""

# Set the project
echo "Setting GCP project..."
gcloud config set project $PROJECT_ID

# Enable required APIs
echo "Enabling required GCP APIs..."
gcloud services enable \
  compute.googleapis.com \
  container.googleapis.com \
  apigee.googleapis.com \
  servicenetworking.googleapis.com \
  cloudresourcemanager.googleapis.com \
  --project=$PROJECT_ID

echo ""
echo "✅ Setup complete!"
echo ""
echo "Next steps:"
echo "1. cd terraform"
echo "2. Create terraform.tfvars with your configuration"
echo "3. terraform init"
echo "4. terraform plan"
echo "5. terraform apply"
