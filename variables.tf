variable "aws_region" {
  description = "AWS region for BankingOpsAWS IaC."
  type        = string
  default     = "eu-west-1"
}

variable "expected_account_id" {
  description = "Account ID allowed to receive Terraform resources."
  type        = string
  default     = "578336503608"
}

variable "project" {
  description = "Project tag value."
  type        = string
  default     = "bankingops-aws"
}

variable "environment" {
  description = "Deployment environment."
  type        = string
  default     = "dev"
}

variable "owner" {
  description = "Owner tag value."
  type        = string
  default     = "elton"
}

variable "cost_center" {
  description = "Cost allocation tag value."
  type        = string
  default     = "technical-test"
}

variable "github_repository" {
  description = "GitHub repository in OWNER/REPOSITORY form."
  type        = string
  default     = "mboumela-elton/BankingOpsAWS-IaC"
}

variable "github_owner_id" {
  description = "Numeric GitHub owner ID included in the OIDC subject claim."
  type        = string
  default     = "118753928"
}

variable "github_repository_id" {
  description = "Numeric GitHub repository ID included in the OIDC subject claim."
  type        = string
  default     = "1398135867"
}

variable "github_branches" {
  description = "Branches allowed to assume the Terraform plan role."
  type        = set(string)
  default     = ["master", "develop"]
}

variable "terraform_plan_role_name" {
  description = "IAM role assumed by GitHub Actions for Terraform plan."
  type        = string
  default     = "BankingOpsAWS-IaC-Plan"
}

variable "terraform_state_bucket_arn" {
  description = "ARN of the pre-created S3 bucket containing Terraform state."
  type        = string
  default     = ""
}

variable "github_oidc_thumbprint" {
  description = "SHA-1 thumbprint for token.actions.githubusercontent.com."
  type        = string
  default     = "6938fd4d98bab03faadb97b34396831e3780aea1"
}
