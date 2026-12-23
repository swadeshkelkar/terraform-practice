terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.23"
    }
  }
}

provider "aws" {
  region     = "ap-south-1"
  access_key = "AKIAEXAMPLEKEY"
  secret_key = "example-secret"

  default_tags  {
    tags = {
      Project = "terraform-practice"
    }
  }
}

resource "aws_budget_budget" "monthly" {
  name         = "monthly-budget"
  budget_type  = "COST"
  limit_amount = "10"
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 50
    threshold_type             = "PERCENTAGE"
    notification_type          = "ACTUAL"
    subscriber_email_addresses = var.alert_email
  }
}

variable "alert_email" {
  type = string
}

output "logged_in_as" {
  value = aws_caller_identity.current.arn
}

data "aws_caller_identity" "current" {}