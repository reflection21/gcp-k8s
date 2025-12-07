variable "deployment_prefix" {
  type        = string
  description = "type of env"
}

variable "pods_subnet" {
  type        = string
  description = "name of pods subnet"
}

variable "services_subnet" {
  type        = string
  description = "name of services subnet"
}

variable "main_vpc" {
  type        = string
  description = "k8s network"
}

variable "subnet_nodes" {
  type        = string
  description = "subnet nodes"
}

variable "my_ip" {
  type        = string
  description = "access from my ip"
}

variable "subnet_nodes_cidr" {
  type        = string
  description = "access to the cluster from subnet nodes"
}

variable "sa_node_pool" {
  type        = string
  description = "sa node pool"
}
