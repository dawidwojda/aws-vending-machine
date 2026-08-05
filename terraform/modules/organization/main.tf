resource "aws_organizations_organization" "this" {
  feature_set          = "ALL"
  enabled_policy_types = var.enabled_organization_policy_types
}

resource "aws_organizations_organizational_unit" "this" {
  for_each = var.organizational_units

  name      = each.key
  parent_id = aws_organizations_organization.this.roots[0].id
}

resource "aws_organizations_policy" "this" {
  for_each = var.scp
  name     = each.key
  content  = data.aws_iam_policy_document.this[each.key].json

  depends_on = [aws_organizations_organization.this]
}

resource "aws_organizations_policy_attachment" "this" {
  for_each = toset(local.attachments)

  target_id = aws_organizations_organizational_unit.this[split("|", each.value)[0]].id
  policy_id = aws_organizations_policy.this[split("|", each.value)[1]].id
}