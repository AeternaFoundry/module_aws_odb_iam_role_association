resource "aws_odb_iam_role_association" "odb_iam_role_associations" {
  for_each = var.odb_iam_role_associations

  aws_integration = each.value.aws_integration
  iam_role_arn    = each.value.iam_role_arn
  resource_arn    = each.value.resource_arn
  region          = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

