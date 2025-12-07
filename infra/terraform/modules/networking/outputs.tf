output "pods_subnet_name" {
  value       = google_compute_subnetwork.subnet_nodes.secondary_ip_range[0].range_name
  description = "name of subnet pods"
}

output "services_subnet_name" {
  value       = google_compute_subnetwork.subnet_nodes.secondary_ip_range[1].range_name
  description = "name of subnet services"
}

output "main_vpc" {
  value       = google_compute_network.main_vpc.id
  description = "main vpc"
}

output "subnet_nodes" {
  value       = google_compute_subnetwork.subnet_nodes.id
  description = "subnet nodes"
}

output "subnet_nodes_cidr" {
  value       = google_compute_subnetwork.subnet_nodes.ip_cidr_range
  description = "cidr subnet nodes"
}
