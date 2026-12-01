locals {
  # Bootstrapped VMs are created stopped, so the VM resource has no addresses at create time;
  # the bootstrap resource reports them once cloud-init has finished.
  node_ips = {
    for k in local.nodes : k => var.cloudinit_bootstrap ? {
      private = proxmox_cloudinit_bootstrap.multi_nic[k].ipv4_addresses["eth0"][0]
      public  = proxmox_cloudinit_bootstrap.multi_nic[k].ipv4_addresses[var.subnet == "public" ? "eth1" : "eth0"][0]
      } : {
      private = proxmox_virtual_environment_vm.cluster_node[k].ipv4_addresses[index(proxmox_virtual_environment_vm.cluster_node[k].network_interface_names, "eth0")][0]
      public  = proxmox_virtual_environment_vm.cluster_node[k].ipv4_addresses[index(proxmox_virtual_environment_vm.cluster_node[k].network_interface_names, var.subnet == "public" ? "eth1" : "eth0")][0]
    }
  }
}

resource "autoglue_server" "node" {
  for_each           = toset([for i in range(0, var.node_count) : tostring(i)])
  hostname           = "${var.role}-${var.name}-${each.key}"
  private_ip_address = local.node_ips[each.key].private
  public_ip_address  = local.node_ips[each.key].public
  role               = var.role
  ssh_key_id         = autoglue_ssh_key.ssh_key.id
  ssh_user           = "cluster"
}


resource "autoglue_node_pool" "node_pool" {
  name = "${var.role}-${var.name}"
  role = var.role
}

resource "autoglue_node_pool_servers" "node_pool_servers" {
  node_pool_id = autoglue_node_pool.node_pool.id
  server_ids   = [for s in autoglue_server.node : s.id]
}


resource "autoglue_taint" "node_taints" {
  for_each = { for idx, taint in var.kubernetes_taints : idx => taint }

  key    = each.value.key
  value  = each.value.value
  effect = each.value.effect
}


resource "autoglue_label" "node_labels" {
  for_each = var.kubernetes_labels
  key      = each.key
  value    = each.value
}

resource "autoglue_annotation" "node_annotations" {
  for_each = var.kubernetes_annotations
  key      = each.key
  value    = each.value
}

resource "autoglue_node_pool_labels" "node_pool_labels" {
  count        = length(var.kubernetes_labels) > 0 ? 1 : 0
  node_pool_id = autoglue_node_pool.node_pool.id
  label_ids    = [for label in autoglue_label.node_labels : label.id]
}

resource "autoglue_node_pool_taints" "node_pool_taints" {
  count        = length(var.kubernetes_taints) > 0 ? 1 : 0
  node_pool_id = autoglue_node_pool.node_pool.id
  taint_ids    = [for taint in autoglue_taint.node_taints : taint.id]
}

resource "autoglue_node_pool_annotations" "node_pool_annotations" {
  count          = length(var.kubernetes_annotations) > 0 ? 1 : 0
  node_pool_id   = autoglue_node_pool.node_pool.id
  annotation_ids = [for annotation in autoglue_annotation.node_annotations : annotation.id]
}
