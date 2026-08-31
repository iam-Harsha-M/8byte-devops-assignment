# Jenkins CI

Required Jenkins plugins:
- Pipeline
- Git
- Credentials Binding
- SonarQube Scanner
- Pipeline: Input Step

Required tools on the Jenkins agent:
- Docker
- AWS CLI v2
- Trivy
- Python 3
- pytest
- SonarScanner CLI

Jenkins performs CI only. It does not run kubectl apply. After an image is pushed to ECR, the pipeline updates the Helm values file in Git. ArgoCD detects that Git change and performs deployment to EKS.
