#!/bin/bash

# Deploy Apigee API Proxies
# This script packages and deploys API proxies to Apigee X

set -e

PROJECT_ID="gke-clusters-337413"
APIGEE_ENV="dev"

echo "=================================="
echo "Deploying Apigee API Proxies"
echo "=================================="
echo "Project: $PROJECT_ID"
echo "Environment: $APIGEE_ENV"
echo ""

# Check if apigeecli is installed
if ! command -v apigeecli &> /dev/null; then
    echo "⚠️  apigeecli not found. Installing..."
    curl -L https://raw.githubusercontent.com/apigee/apigeecli/main/downloadLatest.sh | sh -
    export PATH=$PATH:$HOME/.apigeecli/bin
fi

# Authenticate
echo "Authenticating with GCP..."
gcloud auth application-default login

# Deploy Hello API
echo ""
echo "📦 Deploying hello-api..."
cd apigee/proxies/hello-api
zip -r hello-api.zip apiproxy
apigeecli apis create bundle -f hello-api.zip -n hello-api --org $PROJECT_ID --token $(gcloud auth print-access-token)
apigeecli apis deploy --name hello-api --env $APIGEE_ENV --org $PROJECT_ID --ovr --token $(gcloud auth print-access-token)
rm hello-api.zip
cd ../../..

# Deploy Products API
echo ""
echo "📦 Deploying products-api..."
cd apigee/proxies/products-api
zip -r products-api.zip apiproxy
apigeecli apis create bundle -f products-api.zip -n products-api --org $PROJECT_ID --token $(gcloud auth print-access-token)
apigeecli apis deploy --name products-api --env $APIGEE_ENV --org $PROJECT_ID --ovr --token $(gcloud auth print-access-token)
rm products-api.zip
cd ../../..

echo ""
echo "✅ API Proxies deployed successfully!"
echo ""
echo "⚠️  Important: Update the target endpoint URLs in Apigee console with your GKE service IPs"
echo "   1. Get service IPs: kubectl get services"
echo "   2. Go to Apigee Console: https://apigee.google.com/edge"
echo "   3. Update Target Endpoints for hello-api and products-api"
