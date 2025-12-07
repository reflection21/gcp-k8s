# local variables
locals {
  project_id        = "artem-devops"
  deployment_prefix = "study"
  region            = "europe-west3"
}
# Configure Terragrunt to automatically store tfstate files in an Google Cloud Storage bucket
remote_state {
  backend = "gcs"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    bucket   = "terragrunt-state-artem-devops-study"
    prefix   = "${path_relative_to_include()}/terraform.tfstate"
    project  = local.project_id
    location = local.region
  }
}

# Generate an GCP provider block
generate "provider" {
  path      = "provider.tf"
  if_exists = "overwrite_terragrunt"
  contents  = <<EOF
provider "google" {
  project = var.project_id
  region  = var.region
}

variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

EOF
}

inputs = {
  project_id        = local.project_id
  region            = local.region
  deployment_prefix = local.deployment_prefix
}