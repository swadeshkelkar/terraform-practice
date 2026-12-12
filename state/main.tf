resource "docker_image" "nginx" {
  name = "nginx:latest"
}

# resource "docker_container" "app" {
#   name  = "nginx-container"
#   image = docker_image.nginx.image_id

#   ports {
#     external = 8080
#     internal = 80
#   }
# }

# moved {
#   from = docker_container.web
#   to = docker_container.app
# }

# removed {
#   from = docker_container.app
#   lifecycle {
#     destroy = false
#   }
# }