terraform {
  backend "s3" {
    bucket = "acme-tf-state"
    key = "web/terraform.tfstate"
    region = "ap-south-1"
    encrypt = true
    use_lockfile = true
  }
}

moved {
  from = docker_container.web
  to   = docker_container.frontend
}

removed {
  from = docker_network.legacy
  lifecycle {
    destroy = false
  }
}

import {
  to = docker_container.cache
  id = "3b7e91c..."
}