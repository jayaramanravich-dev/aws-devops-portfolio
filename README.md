# Terraform EKS example

This sample provisions an EKS cluster in an existing VPC and subnets.

1. Install Terraform and configure AWS CLI with an appropriately scoped IAM identity.
2. Copy `terraform.tfvars.example` to `terraform.tfvars` and enter your VPC/subnet IDs.
3. Run `terraform init`, `terraform fmt`, `terraform validate`, and `terraform plan`.
4. Review costs and permissions carefully before `terraform apply`.

EKS control planes, worker nodes, networking, and load balancers can incur charges. When finished with a temporary lab, inspect the destroy plan and run `terraform destroy`. Never commit Terraform state, credentials, or real tfvars files.
