output "sa_node_pool" {
  value       = google_service_account.node_pool.email
  description = "service account for node pool"
}
