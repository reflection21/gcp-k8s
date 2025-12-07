terraform {
  source = "../../terraform/modules/gke/"
}

include "root" {
  path   = find_in_parent_folders()
  expose = true # include variables of parents file
}

dependency "networking" {
  config_path = "../networking"
}

dependency "iam" {
  config_path = "../iam"
}

inputs = {
  pods_subnet       = dependency.networking.outputs.pods_subnet_name
  services_subnet   = dependency.networking.outputs.services_subnet_name
  main_vpc          = dependency.networking.outputs.main_vpc
  subnet_nodes      = dependency.networking.outputs.subnet_nodes
  my_ip             = "91.123.150.70/32"
  subnet_nodes_cidr = dependency.networking.outputs.subnet_nodes_cidr

  sa_node_pool = dependency.iam.outputs.sa_node_pool
}
