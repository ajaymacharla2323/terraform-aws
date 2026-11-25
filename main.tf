resource "aws_iam_user" "users" {
  for_each = var.iam_users

  name = each.key

  tags = {
    ManagedBy = "Terraform"
  }
}

resource "aws_iam_group" "groups" {
  for_each = var.iam_groups

  name = each.key
}

locals {
  group_policy_attachments = flatten([
    for group_name, group in var.iam_groups : [
      for policy_arn in group.policies : {
        key        = "${group_name}/${policy_arn}"
        group_name = group_name
        policy_arn = policy_arn
      }
    ]
  ])
}

resource "aws_iam_group_policy_attachment" "attachments" {
  for_each = {
    for attachment in local.group_policy_attachments :
    attachment.key => attachment
  }

  group      = aws_iam_group.groups[each.value.group_name].name
  policy_arn = each.value.policy_arn
}


resource "aws_iam_user_group_membership" "memberships" {
  for_each = var.iam_users

  user = aws_iam_user.users[each.key].name

  groups = [
    for group_name in each.value.groups :
    aws_iam_group.groups[group_name].name
  ]
}