terraform {
  required_providers {
    digitalocean = {
      source  = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
  required_version = ">= 1.5.0"
}

provider "digitalocean" {
  token = var.do_token
}

data "digitalocean_ssh_key" "zemation" {
  name = var.ssh_key_name
}

resource "digitalocean_droplet" "server" {
  name   = var.droplet_name
  image  = var.droplet_image
  size   = var.droplet_size
  region = var.region

  ssh_keys = [data.digitalocean_ssh_key.zemation.id]

  user_data = templatefile("${path.module}/cloud-init.yaml", {
    sysinfo_version = var.sysinfo_version
  })

  tags = ["zemation", "terraform-managed"]
}