output "cluster_name"    { value = digitalocean_kubernetes_cluster.biflowgo.name }
output "cluster_version" { value = digitalocean_kubernetes_cluster.biflowgo.version }
output "cluster_endpoint" {
  value     = digitalocean_kubernetes_cluster.biflowgo.endpoint
  sensitive = true
}