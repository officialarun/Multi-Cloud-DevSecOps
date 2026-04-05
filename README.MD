
# Terraform backend: single configuration for multiple environments

Use a single backend configuration and supply environment-specific backend settings at init time. Note: Terraform does not support using regular variables (terraform.tfvars) inside the backend block. Instead, provide backend values with `-backend-config` or per-environment backend config files.

## Recommended structure
- Keep a common `backend.tf` with an empty/partial backend block.
- Create per-environment backend config files (or pass `-backend-config` options).

Example `backend.tf`:
```hcl
terraform {
    backend "s3" {}
}
```

Example `backend-prod.conf`:
```
bucket = "my-tf-state-bucket"
key    = "prod/terraform.tfstate"
region = "us-east-1"
dynamodb_table = "terraform-locks"
```

Example `backend-dev.conf`:
```
bucket = "my-tf-state-bucket"
key    = "dev/terraform.tfstate"
region = "us-east-1"
dynamodb_table = "terraform-locks"
```

## Initialize for an environment
Use the appropriate backend config when running `terraform init`:

- Prod:
```
terraform init -backend-config=backend-prod.conf
```

- Dev:
```
terraform init -backend-config=backend-dev.conf
```

Or pass individual settings directly:
```
terraform init \
    -backend-config="bucket=my-tf-state-bucket" \
    -backend-config="key=prod/terraform.tfstate" \
    -backend-config="region=us-east-1" \
    -backend-config="dynamodb_table=terraform-locks"
```

## Notes
- Keep variable files (`terraform.tfvars`) for resource/input variables only; they do not control backend configuration.
- Alternatively, consider Terraform workspaces if a single bucket/key naming scheme per workspace is acceptable.
- Ensure proper IAM and S3/DynamoDB permissions for state and locking.