# Apigee X + GKE POC on GCP

This repository contains a complete proof of concept for exposing GKE services to the internet through Apigee X, with all infrastructure managed by Terraform.

## 🏗️ Architecture

```
Internet → Apigee X → VPC Peering → GKE Internal LoadBalancer → Services
```

- **GKE Cluster**: Private cluster running microservices
- **Apigee X**: API Gateway handling authentication, rate limiting, and routing
- **VPC Peering**: Secure connectivity between Apigee and GKE

## 📋 Prerequisites

1. GCP Project: `gke-clusters-337413`
2. Required tools installed:
   - [Terraform](https://www.terraform.io/downloads) (>= 1.0)
   - [gcloud CLI](https://cloud.google.com/sdk/docs/install)
   - [kubectl](https://kubernetes.io/docs/tasks/tools/)
3. GCP permissions:
   - Compute Admin
   - Kubernetes Engine Admin
   - Apigee Admin
   - Service Account Admin
   - Network Admin

## 🚀 Quick Start

### 1. Enable Required APIs

```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

### 2. Configure Terraform Variables

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your settings
```

### 3. Deploy Infrastructure

```bash
cd terraform
terraform init
terraform plan
terraform apply
```

This will create:
- VPC network with subnets
- GKE cluster (private nodes)
- Apigee X instance
- VPC peering between Apigee and GKE

### 4. Deploy Sample Services to GKE

```bash
# Get cluster credentials
gcloud container clusters get-credentials apigee-gke-cluster \
  --region europe-west1 \
  --project gke-clusters-337413

# Deploy services
kubectl apply -f kubernetes/hello-service.yaml
kubectl apply -f kubernetes/products-service.yaml

# Wait for LoadBalancer IPs
kubectl get services -w
```

### 5. Update Apigee Target Endpoints

Get the internal LoadBalancer IPs:
```bash
kubectl get svc hello-service -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
kubectl get svc products-service -o jsonpath='{.status.loadBalancer.ingress[0].ip}'
```

Update the target endpoint URLs in:
- `apigee/proxies/hello-api/apiproxy/targets/default.xml`
- `apigee/proxies/products-api/apiproxy/targets/default.xml`

### 6. Deploy Apigee Proxies

```bash
chmod +x scripts/deploy-apigee-proxies.sh
./scripts/deploy-apigee-proxies.sh
```

### 7. Create API Products and Developer Apps

```bash
# Create API Product
gcloud alpha apigee products create hello-product \
  --organization=gke-clusters-337413 \
  --display-name="Hello API Product" \
  --environments=dev \
  --apis=hello-api,products-api

# Create Developer
gcloud alpha apigee developers create developer@example.com \
  --organization=gke-clusters-337413 \
  --first-name=Test \
  --last-name=Developer

# Create App (this generates an API Key)
gcloud alpha apigee apps create hello-app \
  --organization=gke-clusters-337413 \
  --developer=developer@example.com \
  --api-products=hello-product

# Get the API Key
gcloud alpha apigee apps describe hello-app \
  --organization=gke-clusters-337413 \
  --developer=developer@example.com
```

## 🧪 Testing

### Get your Apigee runtime hostname:

```bash
cd terraform
terraform output apigee_hostname
```

### Test Hello API:

```bash
export APIGEE_HOST=$(cd terraform && terraform output -raw apigee_hostname)
export API_KEY="your-api-key-from-app"

curl -H "x-api-key: $API_KEY" https://$APIGEE_HOST/hello
```

Expected response:
```json
{
  "message": "Hello, world!",
  "version": "2.0.0"
}
```

### Test Products API:

```bash
curl -H "x-api-key: $API_KEY" https://$APIGEE_HOST/products
```

Expected response:
```json
{
  "products": [
    {"id": 1, "name": "Product A", "price": 29.99},
    {"id": 2, "name": "Product B", "price": 49.99}
  ]
}
```

## 📊 What's Included

### Sample Microservices

1. **Hello Service** (`/hello`)
   - Simple REST API returning JSON
   - Demonstrates basic routing

2. **Products Service** (`/products`)
   - CRUD-style API
   - Demonstrates response caching

### Apigee Policies

- **API Key Verification**: Authenticates requests
- **Spike Arrest**: Rate limiting (10 requests per minute)
- **Response Cache**: Caches GET responses for 5 minutes
- **CORS**: Enables cross-origin requests

## 🔧 Customization

### Adding New Services

1. Create Kubernetes deployment in `kubernetes/`
2. Create Apigee proxy in `apigee/proxies/`
3. Update backend service IP in target endpoint
4. Deploy using scripts

### Modifying Policies

Edit policy XML files in `apigee/proxies/*/apiproxy/policies/`

Common modifications:
- Rate limits: Edit `SpikeArrest.xml`
- Cache TTL: Edit `ResponseCache.xml`
- Authentication: Edit `VerifyAPIKey.xml`

## 🧹 Cleanup

```bash
cd terraform
terraform destroy
```

**Warning**: This will delete all resources including the GKE cluster and Apigee instance.

## 📝 Notes

- GKE cluster uses private nodes for security
- Services use internal LoadBalancers (not publicly accessible)
- Apigee connects via VPC peering to internal IPs
- All traffic is routed through Apigee (single entry point)

## 🔐 Security Best Practices

1. **API Keys**: Rotate regularly
2. **VPC Peering**: Only Apigee can access GKE services
3. **Private Nodes**: GKE nodes have no public IPs
4. **Rate Limiting**: Prevents API abuse
5. **HTTPS Only**: All external traffic is encrypted

## 📚 Additional Resources

- [Apigee X Documentation](https://cloud.google.com/apigee/docs)
- [GKE Documentation](https://cloud.google.com/kubernetes-engine/docs)
- [Terraform GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)

## 🤝 Contributing

Feel free to submit issues and enhancement requests!

## 📄 License

MIT License
