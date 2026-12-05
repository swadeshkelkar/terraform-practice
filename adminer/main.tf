resource "docker_image" "postgres" {
  name         = "postgres:16"
  keep_locally = true
}

resource "docker_image" "adminer" {
  name         = "adminer:latest"
  keep_locally = true
}

resource "docker_network" "app_net" {
  name = "app_net"
}

resource "docker_volume" "db_data" {
  name = "db_data"
}

resource "docker_container" "db" {
  name  = "db"
  image = docker_image.postgres.image_id

  env          = ["POSTGRES_PASSWORD=example"]
  network_mode = "bridge"
  networks_advanced {
    name = docker_network.app_net.name
  }

  volumes {
    volume_name    = docker_volume.db_data.name
    container_path = "/var/lib/postgresql/data"
  }
}

resource "docker_container" "adminer" {
  name  = "adminer"
  image = docker_image.adminer.image_id

  env          = ["ADMINER_DEFAULT_SERVER=${docker_container.db.name}"]
  network_mode = "bridge"

  networks_advanced {
    name = docker_network.app_net.name
  }

  ports {
    internal = 8080
    external = 8081
  }

  //depends_on = [docker_container.db]
}