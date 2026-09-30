locals {
  common_tags = {
    Project            = var.project
    Environment        = var.environment
    Owner              = var.owner
    CostCenter         = var.cost_center
    ManagedBy          = "terraform"
    AutoShutdown       = "true"
    DataClassification = "non-production"
    BudgetState        = "active"
  }

  github_subjects = concat(
    [
      for branch in var.github_branches : "repo:${split("/", var.github_repository)[0]}@${var.github_owner_id}/${split("/", var.github_repository)[1]}@${var.github_repository_id}:ref:refs/heads/${branch}"
    ],
    ["repo:${split("/", var.github_repository)[0]}@${var.github_owner_id}/${split("/", var.github_repository)[1]}@${var.github_repository_id}:pull_request"]
  )
}
