output "iam_users" {
  description = "Created IAM users"

  value = {
    for username, user in aws_iam_user.users :
    username => user.arn
  }
}

output "iam_groups" {
  description = "Created IAM groups"

  value = {
    for group_name, group in aws_iam_group.groups :
    group_name => group.arn
  }
}