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
      for branch in var.github_branches : "repo:${var.github_repository}:ref:refs/heads/${branch}"
    ],
    ["repo:${var.github_repository}:pull_request"]
  )
}
