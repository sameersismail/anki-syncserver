variable "do_token" {
  description = "DigitalOcean API token."
  type        = string
  sensitive   = true
}

variable "tailscale_authkey" {
  description = "Tailscale auth key (pre-auth or reusable)."
  type        = string
  sensitive   = true
}

variable "droplet_name" {
  description = "Droplet name and Tailscale hostname."
  type        = string
  default     = "anki-syncserver"
}

variable "region" {
  description = "DigitalOcean region slug."
  type        = string
  default     = "sfo3"
}

variable "size" {
  description = "Droplet size slug."
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "image" {
  description = "Droplet image slug."
  type        = string
  default     = "ubuntu-24-04-x64"
}

variable "anki_user" {
  description = "Anki User."
  type        = string
  default     = "sameer"
}

variable "anki_password" {
  description = "Anki Password."
  type        = string
  default     = "pass"
}
