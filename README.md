# 8Byte DevOps Assignment

This project provisions AWS infrastructure using Terraform and deploys a python application to EKS using Helm and ArgoCD. Jenkins is responsible for CI, image scanning and publishing to ECR.

## Flow

Developer -> Jenkins -> tests ->sonarcube(code quality)-> Trivy(fs) -> Docker build -> Trivy(imagescan)-> ECR -> update Helm values -> Git -> ArgoCD -> EKS

Staging and production use separate Helm values files. Production deployment includes a Jenkins manual approval step before the production image tag is updated.

## Structure

- terraform/ AWS VPC, EKS, ECR and RDS
- app/ sample Flask application
- helm/8byte-app/ application Helm chart
- argocd/ staging and production ArgoCD Applications
- jenkins/ Jenkins pipeline
- monitoring/ Prometheus and Grafana setup notes
- docs/ architecture and assignment notes

## Architecture


Developer -> Git -> Jenkins -> Tests/Scans -> ECR
                                  |
                                  v
                         Update GitOps image tag
                                  |
                                  v
                               Argo CD
                                  |
                                  v
                                 EKS
                     /            |             \
                staging       production       monitoring
                                  |
                                  v
                             RDS PostgreSQL






## CI/CD flow

Jenkins runs tests, SonarQube analysis, quality gate validation, Trivy scans, Docker build and ECR push. Jenkins then updates the environment-specific Helm values file. ArgoCD watches the repository and deploys the Helm release to EKS.


## Repository layout

app/             Sample Flask application
terraform/       AWS infrastructure
kubernetes/      manifests files
argocd/          Argo CD Application definitions
jenkins/         Jenkins pipeline for ci-cd
monitoring/      Prometheus/Grafana  and dashboards
docs/            Architecture and implementation notes
scripts/         Helper scripts


## Deployment order

1. Create an S3 bucket and DynamoDB table for Terraform state.
2. Configure `terraform/environments/dev/backend.tf` and `terraform.tfvars`.
3. Run Terraform to create VPC, EKS, ECR and RDS.
4. Configure kubectl for the EKS cluster.
5. Install AWS Load Balancer Controller for ingress.
6. Install Argo CD.
7. Install monitoring stack.
8. Configure Jenkins credentials and environment variables.
9. Push the repository to GitHub/GitLab.
10. Register the repository in Argo CD and apply the Application manifests.


Application endpoints:
- /health  --- for healthchecks
- /metrics --- for prometheus data
- /

## Cost Optimization

The following measures were considered in this implementation:

- Used right-sized EKS managed node groups for the expected workload.
- Configured Horizontal Pod Autoscaler to scale application pods based on CPU utilization.
- Defined CPU and memory requests/limits to avoid resource over-provisioning.
- Used smaller resource configurations for the staging environment.
- Selected a small RDS instance appropriate for the assignment workload.
- Configured controlled RDS backup retention to balance recovery requirements and storage cost.

Future improvements:

- Use Karpenter for dynamic node provisioning and consolidation.
- Use Spot instances for fault-tolerant workloads.
- Configure AWS Budgets and cost alerts.
- Use Prometheus metrics for continuous workload rightsizing.
- Schedule non-production environments to reduce costs outside working hours.

## RDS backup retention

we Don't keep backups forever unnecessarily.
Backup retention: 7 days

we keep backup retention based on application needs 
if developer needs more number of days databackup retention we use aws glacier

## Security Considerations

The following security measures were considered:

### Network Security

- EKS worker nodes are deployed in private subnets.
- RDS PostgreSQL is deployed in private subnets.
- RDS is configured with publicly_accessible = false.
- Security groups restrict network access between infrastructure components.
- The Application Load Balancer is the primary public entry point.

### Terraform State Security

- Terraform state is stored in an S3 remote backend.
- S3 bucket versioning is enabled.
- Server-side encryption is enabled.
- Public access to the state bucket is blocked.
- DynamoDB is used for Terraform state locking.

### CI/CD Security

- SonarQube performs static code analysis.
- Trivy scans source dependencies and container images.
- Jenkins stops the pipeline when configured security or quality checks fail.
- Production deployment requires manual approval.

### Kubernetes Security

- Application resource requests and limits are defined.
- Separate namespaces are used for staging and production.
- Container images are scanned before deployment.


