resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = true
}

resource "docker_container" "legacy-nginx" {
  name  = "legacy-nginx"
  image = docker_image.nginx.name

  ports {
    internal = 80
    external = 8081
  }

  ports {
    internal = 80
    external = 8081
    ip       = "::"
  }

  lifecycle {
    ignore_changes = [ env ]
  }
}

# import {
#   to = docker_container.legacy-nginx
#   id = "164c9647ef30cdbb43440f986b1a9a6dadcce8f9b6e665e837b4137523bee4d8"
# }

import {
  to = docker_container.legacy-two
  id = "6820c7e9f818911bf3e0bd827158c8265d7b3a9a97d00ad760fbe47d38189400"
}