# provider configuration
variable "pm_api_url" {
  description = "Proxmox API URL"
  type        = string
}

variable "pm_api_token_id" {
  description = "Proxmox API token ID"
  type        = string
}

variable "pm_api_token_secret" {
  description = "Proxmox API token secret"
  type        = string
}

variable "pm_tls_insecure" {
  description = "Whether to allow insecure TLS connections to Proxmox"
  type        = bool
  default     = true
}

# 
variable "instance_count" {
  description = "Number of LXC containers to create"
  type        = number
  default     = 3
}


# LXC configuration
variable "target_node" {
  description = "Target Proxmox node for the LXC"
  type        = string
}

variable "hostname" {
  description = "Hostname for the LXC"
  type        = string
}

variable "ostemplate" {
  description = "OS template for the LXC"
  type        = string
}

variable "password" {
  description = "password for the LXC"
  type        = string
  sensitive   = true
}

variable "unprivileged" {
  description = "Whether the LXC should be unprivileged"
  type        = bool
  default     = true
}

variable "cores" {
  description = "Number of CPU cores for the LXC"
  type        = number
}

variable "memory" {
  description = "Memory for the LXC in MB"
  type        = number
}

variable "swap" {
  description = "Swap size for the LXC in MB"
  type        = number
}

variable "start" {
  description = "Whether to start the LXC after creation"
  type        = bool
  default     = true
}



# root filesystem configuration
variable "storage" {
  description = "Storage for the root filesystem of the LXC"
  type        = string
}

variable "size" {
  description = "Size of the root filesystem for the LXC"
  type        = string
}

# network configuration
variable "name" {
  description = "Network interface name for the LXC"
  type        = string
  default     = "eth0"
}

variable "bridge" {
  description = "Network bridge for the LXC network interface"
  type        = string
}

variable "ip" {
  description = "IP address for the LXC network interface"
  type        = string
}



# create a file named : terraform.tfvars in the same directory with the following content
# add below content to terraform.tfvars file

# password            = "rootroot"
# pm_api_url          = "https://192.168.1.102:8006/api2/json"
# pm_api_token_id     = "terraform_user@pam!terraform"
# pm_api_token_secret = "999999-9999-9999-9999-8bfdeb9999"
# ostemplate          = "local:vztmpl/ubuntu-22.04-standard_22.04-1_amd64.tar.zst"
# memory              = 2048
# cores               = 2
# swap                = 2048
# storage             = "local-lvm"
# bridge              = "vmbr0"
# ip                  = "dhcp"
# size                = "8G"
# hostname            = "terraform-lxc1"
# target_node         = "pve2"
