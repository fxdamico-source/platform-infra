Platform Infrastructure

Production-grade, reproducible AWS EKS platform built with Terraform and GitOps.

This repository defines the full cloud-native platform layer for deploying containerized applications using:

Terraform (Infrastructure as Code)

AWS EKS (Kubernetes control plane)

IRSA (IAM Roles for Service Accounts)

Argo CD (GitOps deployment)

AWS Load Balancer Controller (ALB automation)

The platform is fully declarative and can be destroyed and recreated safely.

Architecture Overview

Terraform provisions:

VPC (public + private subnets, NAT)

EKS cluster

Managed node groups

OIDC provider

IAM roles and policies

AWS Load Balancer Controller (via IRSA)

Argo CD (via Helm)

GitOps Application definition

Deployment flow:

Git push (app repo)
    ↓
GitHub Actions builds image → pushes to ECR
    ↓
Argo CD detects change
    ↓
Kubernetes Deployment updates
    ↓
AWS Load Balancer Controller manages ALB
    ↓
Public endpoint serves traffic

No manual kubectl deployments are required.

Repository Structure
platform-infra/
  environments/
    clean/
      main.tf
      providers.tf
      versions.tf
      backend.tf
      helm.tf
      alb-controller.tf
      k8s.tf

Each environment is isolated via remote state.

Prerequisites

AWS CLI configured

Terraform >= 1.6

kubectl

eksctl (only needed for legacy cluster deletion)

An existing app repository using Helm (GitOps target)

Remote State

Terraform state is stored remotely in S3 with DynamoDB state locking.

State files are not committed to Git.

.gitignore includes:

.terraform/
terraform.tfstate
terraform.tfstate.backup
*.tfvars
*.tfplan
Deployment
Initialize
cd environments/clean
terraform init
Create Platform
terraform apply

This will:

Create VPC

Create EKS cluster

Install Argo CD

Install AWS Load Balancer Controller

Deploy application via GitOps

Verify
kubectl get nodes
kubectl get pods -A
kubectl get ingress

Then access the ALB hostname.

Destroy

To fully tear down the environment:

terraform destroy

All infrastructure resources will be removed.

Design Principles

Infrastructure is fully declarative

No manual AWS Console changes

Git is the source of truth

Reproducibility is mandatory

Platform layer is separated from application layer

Cloud integrations use IRSA (no static credentials)

Learning Objectives

This project demonstrates:

Terraform modules for AWS infrastructure

EKS production configuration

IRSA implementation

Helm provider usage

Kubernetes provider usage

GitOps workflow integration

Cloud-native controller debugging

Platform reproducibility validation

Future Improvements

CI pipeline for terraform validate and terraform plan

Environment promotion strategy (dev → staging → prod)

External DNS integration

TLS with ACM + cert-manager

Private endpoint production hardening

Cost optimization (spot node groups)

Status

Fully operational Terraform-native EKS platform with GitOps-managed application and ALB ingress.