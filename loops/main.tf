variable "users" {
  type = list(string)
  default = [ "ravi", "meera" ]
}

resource "terraform_data" "team" {
  for_each = toset(var.users)
  input = each.key
}

moved {
  from = terraform_data.team[1]
  to = terraform_data.team["ravi"]
}

moved {
  from = terraform_data.team[2]
  to = terraform_data.team["meera"]
}