# BankingOpsAWS IaC foundation

This Terraform root is intended to be versioned in the private repository
`mboumela-elton/BankingOpsAWS-IaC`. The parent repository keeps the folder
locally for editing but ignores it through `AWS/.gitignore`.

## Scope

This foundation creates only:

- the GitHub Actions OIDC provider;
- the GitHub Actions Terraform plan role;
- read-only permissions for the plan role;
- optional read/write access to the pre-created Terraform state prefix;
- account and region checks.

It does not create EKS, RDS, ALB, NAT Gateway or application resources.

## Local validation

```bash
aws sso login --profile bankingops-admin
export AWS_PROFILE=bankingops-admin
export AWS_DEFAULT_REGION=eu-west-1
cp terraform.tfvars.example terraform.tfvars
terraform init -backend=false
terraform fmt -check -recursive
terraform validate
terraform plan
```

Before using the remote backend, replace the placeholder in
`backend.hcl.example`, save it as the ignored `backend.hcl`, and initialize:

```bash
terraform init -backend-config=backend.hcl
```

The S3 state bucket must be created and protected before this initialization.
Do not commit `backend.hcl`, `terraform.tfvars`, state files or plan files.

## GitHub Actions role

The trust policy allows only the configured repository and the `master` and
`develop` branches. The plan role is read-only for AWS resources. Applying
infrastructure requires a separate, reviewed role and workflow approval; do
not add administrator permissions to this plan role.
