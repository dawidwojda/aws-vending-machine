variable "organizational_units" {
  type        = map(set(string))
  description = "Set of organizational units"
  nullable    = false
  default     = {}
}

variable "enabled_organization_policy_types" {
  type        = list(string)
  description = "List of enabled policy types"
  nullable    = false
  default     = []

}

variable "scp" {
  type = map(map(object({
    effect    = string
    actions   = list(string)
    resources = list(string)
  })))
  description = "Map of service control policies"
  nullable    = false

}
