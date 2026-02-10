image          = "nginx:latest"
container_name = "nginx_td"
external_port  = 8080

network_name = "td_net"
volume_name  = "td_vol"

environment = {
  ENV = "dev"
}

labels = {
  project = "td-terraform-ansible"
  owner   = "sarah"
}
