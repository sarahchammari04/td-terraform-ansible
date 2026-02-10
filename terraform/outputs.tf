output "container_1_name" {
  value = docker_container.app["container-1"].name
}

output "container_1_id" {
  value = docker_container.app["container-1"].id
}

output "container_2_name" {
  value = docker_container.app["container-2"].name
}

output "container_2_id" {
  value = docker_container.app["container-2"].id
}

output "network_name" {
  value = docker_network.net.name
}

output "volume_name" {
  value = docker_volume.vol.name
}
