# Values are in the private plutarch-config repository.
variable "proxmox_endpoint" {
  type = string
}

variable "proxmox_insecure" {
  description = "Skip Proxmox certificate checks. Leave false and trust the Proxmox CA instead."
  type        = bool
  default     = false
}

variable "cluster_name" {
  type = string
}

variable "vip" {
  type = string
}

variable "vip_interface" {
  type    = string
  default = "eth0"
}

variable "network" {
  type = object({
    cidr        = string
    gateway     = string
    nameservers = list(string)
    bridge      = string
    vlan_id     = number
  })
}

variable "pod_subnets" {
  type = list(string)
}

variable "service_subnets" {
  type = list(string)
}

variable "nodes" {
  type = map(object({
    role         = string
    ip           = string
    vm_id        = number
    proxmox_node = string
    cores        = number
    memory_mb    = number
    disk_gb      = number
    datastore    = string
    data_disk_gb = optional(number)
  }))
}

variable "schedule_on_control_planes" {
  type    = bool
  default = false
}

variable "talos_extensions" {
  type    = list(string)
  default = ["siderolabs/qemu-guest-agent"]
}
