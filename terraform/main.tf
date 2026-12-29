data "digitalocean_kubernetes_versions" "current" {
  version_prefix = "1.36."
}

resource "digitalocean_vpc" "biflowgo" {
  name     = "biflowgo-vpc"
  region   = var.region
  ip_range = "10.110.10.0/24"
}

resource "digitalocean_kubernetes_cluster" "biflowgo" {
  name     = "biflowgo-lab"
  region   = var.region
  version  = data.digitalocean_kubernetes_versions.current.latest_version
  vpc_uuid = digitalocean_vpc.biflowgo.id

  ha = false #high availibity

  auto_upgrade = true
  maintenance_policy {
    day        = "sunday"
    start_time = "04:00"
  }

  node_pool {
    name       = "default"
    size       = var.node_size
    node_count = var.node_count
    tags       = ["biflowgo-lab"]
  }
}