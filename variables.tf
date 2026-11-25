variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "iam_users" {
  description = "IAM users and their group memberships"

  type = map(object({
    groups = list(string)
  }))
}

variable "iam_groups" {
  description = "IAM groups and AWS managed policy ARNs"

  type = map(object({
    policies = list(string)
  }))
}