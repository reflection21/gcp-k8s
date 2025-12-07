variable "deployment_prefix" {
  type        = string
  description = "type of env"
}

variable "subnet_nodes_cidr" {
  type = string
}

variable "subnet_pods_cidr" {
  type = string
}

variable "subnet_services_cidr" {
  type = string
}
