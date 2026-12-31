terraform {
  backend "local" {
    path = "../plutarch-config/bootstrap/production/terraform.tfstate"
  }
}

# Set PROXMOX_VE_API_TOKEN in the environment. Do not put it in a file here.
provider "proxmox" {
  endpoint = var.proxmox_endpoint
  insecure = var.proxmox_insecure
}

provider "talos" {}

module "cluster" {
  source = "../plutarch-bootstrap/proxmox-talos-cluster"

  cluster_name               = var.cluster_name
  vip                        = var.vip
  vip_interface              = var.vip_interface
  network                    = var.network
  pod_subnets                = var.pod_subnets
  service_subnets            = var.service_subnets
  nodes                      = var.nodes
  talos_extensions           = var.talos_extensions
  schedule_on_control_planes = var.schedule_on_control_planes
}

output "talosconfig" {
  value     = module.cluster.talosconfig
  sensitive = true
}

output "kubeconfig" {
  value     = module.cluster.kubeconfig
  sensitive = true
}
