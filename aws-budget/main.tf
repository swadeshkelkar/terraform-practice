provider "aws" {
  profile = "tf-learn"
  region = "ap-south-1"
  default_tags {
    tags = {
        Project = "terraform-practice"
        ManagedBy = "terraform"
    }
  }
}

variable "alert_email" {
  type = string
}

data "aws_caller_identity" "current" {}

resource "aws_budgets_budget" "monthly_budget" {
  name = "monthly-learning-budget"
  time_unit = "MONTHLY"
  budget_type = "COST"
  limit_amount = "4"
  limit_unit = "USD"

  notification {
    comparison_operator = "GREATER_THAN"
    threshold = "80"
    threshold_type = "PERCENTAGE"
    notification_type = "ACTUAL"
    subscriber_email_addresses = [var.alert_email]
  }
}

moved {
  from = aws_budgets_budget.monthly-budget
  to = aws_budgets_budget.monthly_budget
}

output "logged_in_as" {
  value = data.aws_caller_identity.current.arn
}