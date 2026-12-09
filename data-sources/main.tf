data "docker_network" "shared" {
  name = "shared-net"
}

data "docker_registry_image" "nginx" {
  name = "nginx:1.27"
}

resource "docker_image" "nginx" {
  name = data.docker_registry_image.nginx.name
  pull_triggers = [ data.docker_registry_image.nginx.sha256_digest ]
}

resource "docker_container" "web" {
  name = "web"
  image = docker_image.nginx.image_id
  network_mode = "bridge"

networks_advanced {
  name = data.docker_network.shared.name
}

}

output "shared_net_driver" {
  value = data.docker_network.shared.driver
}