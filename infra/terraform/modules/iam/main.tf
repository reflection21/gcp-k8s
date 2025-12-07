# service account for k8s node pool
resource "google_service_account" "node_pool" {
  account_id   = "node-pool"
  display_name = "Service Account for gke node pool"
}
resource "google_project_iam_member" "roles_node_pool" {
  for_each = toset([
    "roles/logging.logWriter",
    "roles/monitoring.metricWriter",
    "roles/container.nodeServiceAccount",
    "roles/compute.instanceAdmin.v1"
    #"roles/iam.serviceAccountUser"
  ])
  project = "artem-devops"
  role    = each.value
  member  = "serviceAccount:${google_service_account.node_pool.email}"
}

# iap tunnel
resource "google_project_iam_member" "iap_tunnel" {
  project = "artem-devops"
  role    = "roles/iap.tunnelResourceAccessor"
  member  = "serviceAccount:terragrunt@artem-devops.iam.gserviceaccount.com" # connect user
}
