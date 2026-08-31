#!/usr/bin/env bash
set -euo pipefail
cd terraform/environments/dev
terraform init
terraform plan -out tfplan
terraform apply tfplan
