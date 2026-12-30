# Plutarch production cluster

This repository contains the Terraform configuration for the Plutarch production cluster. Clone it alongside plutarch-bootstrap and the private plutarch-config repository so the relative paths below resolve.

The cluster runs Talos virtual machines on Proxmox. The shared definition is in
`plutarch-bootstrap/proxmox-talos-cluster`; inputs and state are in
`plutarch-config/bootstrap/production`. See the module README before applying.

    terraform init
    terraform plan -var-file=../plutarch-config/bootstrap/production/terraform.tfvars -out=../plutarch-config/bootstrap/production/tfplan
    terraform apply ../plutarch-config/bootstrap/production/tfplan
