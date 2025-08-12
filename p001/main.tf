terraform {
  required_providers {
    proxmox = {
      source  = "Telmate/proxmox"
      version = "3.0.2-rc03"
    }
  }
}

provider "proxmox" {
  pm_api_url          = "https://192.168.1.102:8006/api2/json"
  pm_api_token_id     = "terraform_user@pam!terraform"
  pm_api_token_secret = "e376fd31-9999-4d45-9999-8bfdeb0e9999"
  pm_tls_insecure     = true
}

variable "lxc_root_password" {
  description = "Root password for the LXC"
  type        = string
  sensitive   = true
}

resource "proxmox_lxc" "lxc" {
  target_node  = "pve2"
  hostname     = "tu-lxc"
  ostemplate   = "local:vztmpl/ubuntu-22.04-standard_22.04-1_amd64.tar.zst"
  password     = var.lxc_root_password
  unprivileged = true
  cores        = 2
  memory       = 2048
  swap         = 2048
  start        = true

  rootfs {
    storage = "local-lvm"
    size    = "8G"
  }

  network {
    name   = "eth0"
    bridge = "vmbr0"
    ip     = "dhcp"
  }
}
