provider "digitalocean" {
  token = var.do_token
}

resource "digitalocean_droplet" "main" {
  name   = var.droplet_name
  region = var.region
  size   = var.size
  image  = var.image

  ssh_keys = []

  user_data = templatefile("${path.module}/cloud-init.yaml.tftpl", {
    tailscale_authkey  = var.tailscale_authkey
    tailscale_hostname = var.droplet_name
    sync_user          = var.anki_user
    sync_pass          = var.anki_password
  })
}

resource "digitalocean_firewall" "locked" {
  name        = "${var.droplet_name}-locked"
  droplet_ids = [digitalocean_droplet.main.id]

  inbound_rule {
    protocol         = "udp"
    port_range       = "41641"
    source_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "tcp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "udp"
    port_range            = "1-65535"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }

  outbound_rule {
    protocol              = "icmp"
    destination_addresses = ["0.0.0.0/0", "::/0"]
  }
}
