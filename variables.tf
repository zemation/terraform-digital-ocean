variable "do_token" {
  description = "DigitalOcean API token"
  type        = string
  sensitive   = true
}

variable "ssh_key_name" {
  description = "Name of the SSH key already registered in your DigitalOcean account"
  type        = string
  default     = "SAM"
}

variable "droplet_name" {
  description = "Name for the droplet"
  type        = string
  default     = "server-zemation"
}

variable "droplet_image" {
  description = "Droplet OS image slug"
  type        = string
  default     = "ubuntu-24-04-x64"
}

variable "droplet_size" {
  description = "Droplet size slug (s-1vcpu-1gb = $6/mo, s-1vcpu-2gb = $12/mo)"
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "region" {
  description = "DigitalOcean region slug"
  type        = string
  default     = "nyc3"
}

variable "sysinfo_version" {
  description = "sysinfo GitHub release version to install (e.g. v1.2.0)"
  type        = string
  default     = "v1.2.0"
}

variable "monitoring_server_ip" {
  description = "IP of your monitoring server (sam)"
  type        = string
  default     = "0.0.0.0/0"
}