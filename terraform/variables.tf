variable "image" {
  type        = string
  description = "Image Docker (ex: nginx:latest)"
}

variable "container_name" {
  type        = string
  description = "Nom du container"
}

variable "external_port" {
  type        = number
  description = "Port exposé sur la machine hôte"
}

variable "internal_port" {
  type        = number
  description = "Port interne dans le container (nginx = 80)"
  default     = 80
}

variable "environment" {
  type        = map(string)
  description = "Variables d'environnement"
  default     = {}
}

variable "network_name" {
  type        = string
  description = "Nom du réseau Docker dédié"
  default     = "td_net"
}

variable "volume_name" {
  type        = string
  description = "Nom du volume Docker persistant"
  default     = "td_vol"
}

variable "container_path" {
  type        = string
  description = "Chemin de montage du volume dans le container"
  default     = "/usr/share/nginx/html"
}

variable "restart_policy" {
  type        = string
  description = "Politique de redémarrage Docker"
  default     = "always"
}

variable "labels" {
  type        = map(string)
  description = "Labels Docker (métadonnées)"
  default     = {}
}

variable "list" {
    type = set(string)
    default = [ "container-1", "container-2" ]
}
