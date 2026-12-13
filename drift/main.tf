resource "docker_image" "nginx" {
  name = "nginx:latest"
}

resource "docker_container" "my-nginx" {
  name = "renamed-nginx"
  image = docker_image.nginx.image_id
  restart = "no"
}