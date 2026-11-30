terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

provider "docker" {}

resource "docker_network" "app" {
  name= "app-net"
}

resource "docker_image" "web" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_image" "tester" {
  name = "busybox:latest"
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

  networks_advanced {
    name = docker_network.app.name
  }
}

resource "docker_container" "tester" {
  name = "tester"
  image = docker_image.tester.image_id
  command = ["sleep","3600"]

  networks_advanced {
    name = docker_network.app.name
  }
}