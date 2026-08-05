locals {
  attachments = flatten([
    for ou, policies in var.organizational_units : [
      for policy in policies : "${ou}|${policy}"
    ]
  ])
}