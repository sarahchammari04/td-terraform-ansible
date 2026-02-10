resource "docker_network" "net" {
  name = var.network_name
}

resource "docker_volume" "vol" {
  name = var.volume_name
}

resource "docker_image" "img" {
  name = var.image
}

resource "docker_container" "app" {
    for_each = var.list
  name    = each.value
  image   = docker_image.img.image_id
  restart = var.restart_policy

  networks_advanced {
    name = docker_network.net.name
  }

  volumes {
    volume_name    = docker_volume.vol.name
    container_path = var.container_path
  }

  ports {
    internal = var.internal_port
    external = var.external_port
  }

  env = [
    for k, v in var.environment : "${k}=${v}"
  ]

  dynamic "labels" {
    for_each = var.labels
    content {
      label = labels.key
      value = labels.value
    }
  }

}
