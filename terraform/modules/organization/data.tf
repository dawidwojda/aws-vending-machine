data "aws_iam_policy_document" "this" {
  for_each = var.scp
  dynamic "statement" {
    for_each = each.value
    content {
      sid       = statement.key
      effect    = statement.value.effect
      actions   = statement.value.actions
      resources = statement.value.resources
    }
  }
}
