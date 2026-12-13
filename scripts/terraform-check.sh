#!/usr/bin/env bash

set -euo pipefail

echo "Checking Terraform formatting..."
terraform -chdir=terraform fmt -check -recursive

echo "Initializing Terraform without a backend..."
terraform -chdir=terraform init -backend=false -input=false

echo "Validating Terraform configuration..."
terraform -chdir=terraform validate

echo "Terraform checks completed successfully."