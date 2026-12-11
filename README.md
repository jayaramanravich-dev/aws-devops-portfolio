# AWS DevOps Portfolio Project

A GitHub-ready demonstration project covering a Python application, Docker, Kubernetes, Helm, Jenkins CI/CD, and Terraform-based Amazon EKS infrastructure.

**Important:** This is a portfolio/lab scaffold, not evidence of production experience. Customize it and run the steps yourself before describing it as completed work. AWS resources can incur charges. Never commit credentials, tokens, kubeconfigs, or Terraform state.

## Architecture
1. Build and test a small Flask app.
2. Package it with Docker.
3. Use Jenkins to test, build, and publish the image.
4. Deploy to Kubernetes using manifests or Helm.
5. Use Terraform to provision an EKS cluster in an existing VPC.

## Tools
AWS EKS, ECR integration point, IAM, VPC, CloudWatch integration point, Terraform, Docker, Kubernetes, Helm, Jenkins, Git, Python, Flask, pytest.

## Local run
```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
python app/main.py
```
Visit http://127.0.0.1:5000/health

Test and build:
```bash
pytest -q
docker build -t sample-app:local .
docker run --rm -p 5000:5000 sample-app:local
```

## Kubernetes
Replace the placeholder image in `k8s/deployment.yaml`, then:
```bash
kubectl apply -f k8s/
kubectl get deployments,pods,services
```

Or deploy with Helm:
```bash
helm upgrade --install sample-app ./helm/sample-app --set image.repository=YOUR_REGISTRY/YOUR_IMAGE --set image.tag=YOUR_TAG
```

## Terraform EKS
See `terraform/eks/README.md`. Review the plan and expected AWS costs before applying. Destroy temporary lab resources when finished.

## GitHub repository description
AWS DevOps portfolio demonstrating Docker, Kubernetes, Helm, Jenkins CI/CD, Terraform, and AWS EKS deployment patterns.
