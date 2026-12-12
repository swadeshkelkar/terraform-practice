terraform {
  required_version = ">=1.6"
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }

  backend "local" {
    path = "../state/nginx-v2.tfstate"
  }
}

provider "docker" {}