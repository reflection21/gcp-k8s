# availablity zones
data "google_compute_zones" "available_zones" {
  status = "UP"
}
# k8s
resource "google_container_cluster" "my_cluster" {
  name           = "${var.deployment_prefix}-k8s-cluster"
  node_locations = slice(data.google_compute_zones.available_zones.names, 0, 2)

  ip_allocation_policy {
    cluster_secondary_range_name  = var.pods_subnet
    services_secondary_range_name = var.services_subnet
  }

  deletion_protection      = false
  initial_node_count       = 1
  remove_default_node_pool = true
  network                  = var.main_vpc
  subnetwork               = var.subnet_nodes

  # public cluster
  private_cluster_config {
    enable_private_nodes    = false
    enable_private_endpoint = false
    #master_ipv4_cidr_block  = "10.4.20.0/28"
  }

  master_authorized_networks_config {
    cidr_blocks {
      cidr_block   = var.my_ip
      display_name = "local"
    }

    cidr_blocks {
      cidr_block   = var.subnet_nodes_cidr
      display_name = "k8s-nodes"
    }
  }

  release_channel {
    channel = "STABLE"
  }

  resource_labels = {
    env  = "${var.deployment_prefix}-k8s"
    team = "devops"
  }

  timeouts {
    create = "20m"
    update = "10m"
    delete = "10m"
  }
}

# node pool
resource "google_container_node_pool" "node_pool" {
  name       = "${var.deployment_prefix}-node-pool"
  cluster    = google_container_cluster.my_cluster.name
  node_count = 1
  node_config {
    service_account = var.sa_node_pool
    boot_disk {
      size_gb   = 12
      disk_type = "pd-balanced"
    }
    shielded_instance_config {
      enable_secure_boot          = true # Ensure node boot components are verified
      enable_integrity_monitoring = true
    }
    preemptible  = true
    machine_type = "e2-standard-2"

    oauth_scopes = [
      "https://www.googleapis.com/auth/logging.write",
      "https://www.googleapis.com/auth/monitoring",
    ]
    tags = ["k8s-nodes"]
  }

  autoscaling {
    min_node_count = 1
    max_node_count = 2
    # total_min_node_count = 2
    # total_max_node_count = 4
    location_policy = "BALANCED"
  }

  management {
    auto_upgrade = true # Enable auto-upgrade nodes
    auto_repair  = true
  }
}
