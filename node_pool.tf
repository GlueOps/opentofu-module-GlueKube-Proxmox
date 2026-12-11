module "node_pool" {
  for_each                = { for np in var.node_pools : np.name => np }
  source                  = "./modules/gluekube"
  name                    = each.value.name
  role                    = each.value.role
  node_count              = each.value.node_count
  subnet                  = each.value.subnet
  kubernetes_labels       = each.value.kubernetes_labels
  kubernetes_taints       = each.value.kubernetes_taints
  kubernetes_annotations  = each.value.kubernetes_annotations
  cluster_name            = var.autoglue.autoglue_cluster_name
  attached                = each.value.attached
  proxmox_config          = var.proxmox_config
  waggle_datacenter_id    = var.waggle_datacenter_id
  waggle_slot_name        = each.value.waggle_slot_name
  captain_domain          = var.autoglue.route_53_config.domain_name
  public_mac_addresses    = each.value.public_mac_addresses
  datastore_id            = each.value.datastore_id
  cloud_init_datastore_id = each.value.cloud_init_datastore_id
  file_format             = each.value.file_format
  bastion_id              = one(proxmox_virtual_environment_vm.bastion[*].id)
}

resource "autoglue_cluster_node_pools" "autoglue_cluster_node_pools" {
  cluster_id = autoglue_cluster.cluster.id
  node_pool_ids = [
    for np in module.node_pool : np.node_pool_id if np.attached
  ]
}
