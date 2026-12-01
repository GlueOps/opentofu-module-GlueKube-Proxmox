variable "proxmox_config" {
  description = "Proxmox infrastructure configuration including network bridges."
  type = object({
    networks = object({
      public = object({
        name = string
      })
      private = object({
        name    = string
        vlan_id = optional(number)

      })
      nat = object({
        name    = string
        vlan_id = optional(number)
      })
    })
  })
}

variable "subnet" {
  type        = string
  description = "The subnet type: 'public' maps to vmbr_public, 'private' maps to vmbr_lan"
  default     = "public"

  validation {
    condition     = contains(["public", "private"], var.subnet)
    error_message = "subnet must be either 'public' or 'private'."
  }
}

variable "node_count" {
  type    = number
  default = 1
}

variable "role" {
  type = string
}

variable "kubernetes_labels" {
  type = map(string)
}

variable "kubernetes_annotations" {
  type = map(string)
}

variable "kubernetes_taints" {
  type = list(object({
    key    = string
    value  = string
    effect = string
  }))
  default = []
}

variable "name" {
  type = string
}

variable "cluster_name" {
  type = string
}

variable "attached" {
  type = bool
}

variable "waggle_datacenter_id" {
  type    = string
  default = null
}

variable "waggle_slot_name" {
  type = string
}

variable "captain_domain" {
  type        = string
  description = "The cluster's captain domain. Used to derive a deterministic, per-cluster Proxmox vm_id prefix."
}

variable "cloudinit_bootstrap" {
  type        = bool
  default     = false
  description = "Bootstrap nodes with proxmox_cloudinit_bootstrap (seed ISO on first boot) instead of a Proxmox cloud-init snippet. Only enable it on a new pool: the bootstrap resource can't adopt a VM that is already running."
}
