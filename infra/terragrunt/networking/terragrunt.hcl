terraform {
  source = "../../terraform/modules/networking"
}

include "root" {
  path   = find_in_parent_folders()
  expose = true # include variables of parents file
}

inputs = {
  subnet_nodes_cidr    = "192.168.1.0/24"
  subnet_pods_cidr     = "10.1.0.0/16"
  subnet_services_cidr = "10.2.0.0/20"
}