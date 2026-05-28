output "droplet_ip" {
  description = "Public IP address of the droplet"
  value       = digitalocean_droplet.server.ipv4_address
}

output "droplet_id" {
  description = "DigitalOcean droplet ID"
  value       = digitalocean_droplet.server.id
}

output "droplet_name" {
  description = "Droplet name"
  value       = digitalocean_droplet.server.name
}

output "droplet_region" {
  description = "Deployed region"
  value       = digitalocean_droplet.server.region
}

output "ssh_command" {
  description = "SSH command to connect"
  value       = "ssh root@${digitalocean_droplet.server.ipv4_address}"
}