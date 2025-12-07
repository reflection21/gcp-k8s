# vpc
resource "google_compute_network" "main_vpc" {
  name                                      = "${var.deployment_prefix}-main-vpc"
  description                               = "main vpc"
  routing_mode                              = "REGIONAL"
  bgp_best_path_selection_mode              = "STANDARD"
  mtu                                       = 1460
  auto_create_subnetworks                   = false
  delete_default_routes_on_create           = false
  network_firewall_policy_enforcement_order = "AFTER_CLASSIC_FIREWALL"
}

# subnet for nodes
resource "google_compute_subnetwork" "subnet_nodes" {
  name                     = "${var.deployment_prefix}-subnet-nodes"
  network                  = google_compute_network.main_vpc.id
  description              = "subnet for k8s nodes"
  ip_cidr_range            = var.subnet_nodes_cidr
  private_ip_google_access = true

  secondary_ip_range {
    range_name    = "${var.deployment_prefix}-subnet-pods"
    ip_cidr_range = var.subnet_pods_cidr
  }

  secondary_ip_range {
    range_name    = "${var.deployment_prefix}-subnet-services"
    ip_cidr_range = var.subnet_services_cidr
  }
}

# router
resource "google_compute_router" "router" {
  name        = "${var.deployment_prefix}-router"
  description = "Cloud Router for private NAT"
  network     = google_compute_network.main_vpc.id
}

# nat
resource "google_compute_router_nat" "nat" {
  name                               = "${var.deployment_prefix}-nat"
  router                             = google_compute_router.router.name
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"
  type                               = "PUBLIC"

  subnetwork {
    name                    = google_compute_subnetwork.subnet_nodes.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }

  log_config {
    enable = true
    filter = "ALL"
  }
}

# ssh connect to nodes
resource "google_compute_firewall" "nodes_ssh" {
  name          = "${var.deployment_prefix}-ssh-connect-k8s-nodes"
  network       = google_compute_network.main_vpc.id
  source_ranges = ["35.235.240.0/20"]
  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
  target_tags = ["k8s-nodes"]
}

