
output "lb_ip" {
  value       = digitalocean_loadbalancer.wp_lb.ip
  description = "IP do Load Balancer"
}

output "wp_vm_ips" {
  value       = digitalocean_droplet.vm_wp[*].ipv4_address
  description = "IP dos servidores WordPress"
}

output "nfs_ip" {
  value       = digitalocean_droplet.vm_nfs.ipv4_address
  description = "IP do servidor NFS"
}

output "database_username" {
  value       = digitalocean_database_user.wp_database_user.name
  description = "Nome de usuário do banco de dados"
}

output "database_password" {
  value       = digitalocean_database_user.wp_database_user.password
  description = "Senha do banco de dados"
  sensitive   = true
}
