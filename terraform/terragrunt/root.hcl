terragrunt_version_constraint = "~> 1.1.0"

generate "provider" {
  path      = "_provider.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<EOF
provider "aws" {
  region = "eu-central-1"
}
EOF
}

generate "versions" {
  path      = "_versions.tf"
  if_exists = "overwrite_terragrunt"

  contents = <<EOF
terraform {
  required_version = "~> 1.15.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.55.0"
    }
  }
}
EOF
}

remote_state {
  backend = "s3"
  generate = {
    path      = "_backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    bucket       = "tf-state-${get_aws_account_id()}-eu-central-1"
    key          = "${path_relative_to_include()}/terraform.tfstate"
    use_lockfile = true
    region       = "eu-central-1"
  }
}
