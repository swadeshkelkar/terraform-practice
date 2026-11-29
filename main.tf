terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

provider "docker" {}

resource "docker_image" "web" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "web" {
  name    = "my-web"
  image   = docker_image.web.image_id
  restart = "unless-stopped"
  env     = ["IMAGE=${docker_image.web.name}"]
  ports {
    internal = 80
    external = 8080
  }
}