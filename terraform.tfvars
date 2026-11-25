aws_region = "ap-south-1"

iam_users = {
  ajay = {
    groups = ["administrators"]
  }

  rahul = {
    groups = ["developers"]
  }

  priya = {
    groups = ["developers"]
  }

  sneha = {
    groups = ["auditors"]
  }
}

iam_groups = {
  administrators = {
    policies = [
      "arn:aws:iam::aws:policy/AdministratorAccess"
    ]
  }

  developers = {
    policies = [
      "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
    ]
  }

  auditors = {
    policies = [
      "arn:aws:iam::aws:policy/ReadOnlyAccess"
    ]
  }
}