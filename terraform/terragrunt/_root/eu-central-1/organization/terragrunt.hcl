include "root" {
  path = find_in_parent_folders("root.hcl")
}

terraform {
  source = "${dirname(find_in_parent_folders("root.hcl"))}/../modules/organization"
}

inputs = {
  organizational_units = {
    "active"    = ["RestrictOrganization"],
    "suspended" = ["SuspendedAccounts"]
  }
  enabled_organization_policy_types = ["SERVICE_CONTROL_POLICY"]
  scp = {
    RestrictOrganization = {
      DenyOrganizationExit = {
        effect    = "Deny"
        actions   = ["organizations:LeaveOrganization"]
        resources = ["*"]
      },
      DenyOrganizationIAMRoleManipulation = {
        effect    = "Deny"
        actions   = ["iam:*"]
        resources = ["arn:aws:iam::*:role/terragrunt"]
      }
    },
    SuspendedAccounts = {
      DenyAllActions = {
        effect    = "Deny"
        actions   = ["*"]
        resources = ["*"]
      }
    }
  }
}
