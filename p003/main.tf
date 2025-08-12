terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.2-rc03"
    }
  }
}



provider "proxmox" {
  pm_api_url          = var.pm_api_url
  pm_api_token_id     = var.pm_api_token_id
  pm_api_token_secret = var.pm_api_token_secret
  pm_tls_insecure     = var.pm_tls_insecure
}



resource "proxmox_lxc" "lxc" {
  count        = var.instance_count
  target_node  = var.target_node
  hostname     = "${var.hostname}${count.index + 1}"
  ostemplate   = var.ostemplate
  password     = var.password
  unprivileged = var.unprivileged
  cores        = var.cores
  memory       = var.memory
  swap         = var.swap
  start        = var.start

  rootfs {
    storage = var.storage
    size    = var.size
  }

  network {
    name   = var.name
    bridge = var.bridge
    ip     = var.ip
  }
}
