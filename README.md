<!-- BEGIN_TF_DOCS -->
# opentofu-module-GlueKube-Proxmox

This opentofu module deploys a Kubernetes cluster on Proxmox VE using GlueKube.

```hcl

module "captain" {
  source                = "git::https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox?ref=v0.7.0" # x-release-please-version
  gluekube_docker_image = "ghcr.io/glueops/gluekube"
  gluekube_docker_tag   = "v1.34.11-gluekube.9"

  provider_credentials = var.provider_credentials

  waggle_endpoint      = var.waggle_endpoint
  waggle_api_key       = var.waggle_api_key
  waggle_datacenter_id = var.waggle_datacenter_id

  cluster_metadata = {
    calico_network_calico_cidr = "172.16.0.0/16"
    network_service_cidr       = "192.168.0.0/16"
    cloud                      = "proxmox"
    cloud_vars = {
      calico_node_address_autodetection_v4 = "10.62.0.0/15"
    }
  }

  proxmox_config = {
    networks = {
      public = {
        name = "vmbr_public"
      }
      private = {
        name    = "vmbr_lan"
        vlan_id = 101
      }
      nat = {
        name    = "vmbr_nat"
        vlan_id = 201
      }
    }
  }

  bastion = {
    waggle_slot_name = "medium"
  }

  autoglue = {
    autoglue_cluster_name = var.autoglue_cluster_name

    credentials = {
      autoglue_key        = var.autoglue_key
      autoglue_org_secret = var.autoglue_org_secret
      base_url            = var.autoglue_base_url
    }

    route_53_config = {
      aws_region    = var.route53_region
      domain_name   = var.domain_name
      zone_id       = var.route53_zone_id
      credential_id = var.autoglue_credentials_id
    }
  }

  node_pools = [
{
      "name" : "master-node-pool",
      "subnet" : "private",
      "node_count" : 3,
      "role" : "master",
      "kubernetes_labels" : {},
      "kubernetes_taints" : [],
      "waggle_slot_name" : "large"
    },
    {
      "role" : "worker",
      "name" : "glueops-platform-node-pool",
      "subnet" : "private",
      "node_count" : 3,
      "kubernetes_labels" : {
        "glueops.dev/role" : "glueops-platform"
      },
      "kubernetes_taints" : [
        {
          key    = "glueops.dev/role"
          value  = "glueops-platform"
          effect = "NoSchedule"
        }
      ],
      "waggle_slot_name" : "large"
    },
    {
      "role" : "worker",
      "name" : "clusterwide",
      "subnet" : "private",
      "node_count" : 2,
      "kubernetes_labels" : {},
      "kubernetes_taints" : [],
      "waggle_slot_name" : "large"
    },

    {
      "role" : "worker",
      "name" : "public-loadbalancer-node-pool",
      "subnet" : "public",
      "node_count" : 2,
      "kubernetes_labels" : {
        "use-as-loadbalancer" : "public-traefik",
      },
      "kubernetes_taints" : [
        {
          key    = "dedicated"
          value  = "public-traefik"
          effect = "NoSchedule"
        }
      ],
      "waggle_slot_name" : "large"
    },
    {
      "role" : "worker",
      "name" : "platform-loadbalancer-node-pool",
      "subnet" : "public",
      "node_count" : 2,
      "kubernetes_labels" : {
        "use-as-loadbalancer" : "platform-traefik",
      },
      "kubernetes_taints" : [
        {
          key    = "dedicated"
          value  = "platform-traefik"
          effect = "NoSchedule"
        }
      ],
      "waggle_slot_name" : "large"
    },
    {
      "role" : "worker",
      "name" : "nginx-loadbalancer-node-pool",
      "subnet" : "public",
      "node_count" : 2,
      "kubernetes_labels" : {
        "use-as-loadbalancer" : "public",
      },
      "kubernetes_taints" : [
        {
          key    = "dedicated"
          value  = "public"
          effect = "NoSchedule"
        }
      ],
      "waggle_slot_name" : "large"
    },
  ]
}
```

## Cloud-init

Every node and the bastion boot from a temporary seed ISO: the module attaches it through the Proxmox API, starts the
VM, waits for cloud-init to finish, then deletes the ISO. It needs no SSH to the Proxmox nodes and leaves nothing on
them, so VMs can migrate freely. The ISO goes on the `local` datastore, which must have the `iso` content type, as
`<cluster>-<role>-<pool>-<index>-cloud-init.iso` (the bastion's is `<cluster>-bastion-cloud-init.iso`), so node
pool names may only use letters, digits, `.`, `_` and `-`.

**API token privileges.** On top of the privileges needed to create and manage VMs, the token needs:
- `Datastore.AllocateTemplate`, `Datastore.Allocate` and `Datastore.Audit` on `/storage/local`, to upload, delete and
  list the seed ISO;
- `VM.Config.CDROM`, `VM.PowerMgmt` and `VM.GuestAgent.FileRead` on the VMs, to attach the ISO, start the VM and read
  cloud-init's result through the guest agent.

Administrator and PVEAdmin roles already include them.

**If a bootstrap fails.** Every VM reboots once cloud-init finishes its first boot, and the bootstrap only sees the
result of the last boot, so most first-boot errors (a failed package upgrade or `runcmd`) don't fail the apply. They
show up in AutoGlue's cloud-init wait (GlueKube `v1.35.9-gluekube.4` and later), which stops the action before it
touches the node. The apply itself fails when the guest agent never comes up within 30 minutes, for example because a
package mirror is down; the ISO then stays attached for debugging. cloud-init only runs on a VM's first boot, so
applying again doesn't retry it. Either way, replace the VM:
```sh
tofu apply -replace='module.<name>.module.node_pool["<pool>"].proxmox_virtual_environment_vm.cluster_node["<n>"]'
tofu apply -replace='module.<name>.proxmox_virtual_environment_vm.bastion[0]'   # the bastion
```
`tofu state list | grep cluster_node` shows the node addresses.

**Changing the seed later.** The cloud-init template and SSH key only reach VMs created or replaced afterwards; existing
VMs keep the seed they booted with, even after a module upgrade. To roll a change out, replace the VMs with the commands
above. To rotate a leaked SSH key, replace the key together with its VMs in one apply, or the VMs keep trusting the old one:
```sh
tofu apply -replace='module.<name>.module.node_pool["<pool>"].autoglue_ssh_key.ssh_key' \
  -replace='module.<name>.module.node_pool["<pool>"].proxmox_virtual_environment_vm.cluster_node["<n>"]'   # every node of the pool
tofu apply -replace='module.<name>.autoglue_ssh_key.bastion[0]' -replace='module.<name>.proxmox_virtual_environment_vm.bastion[0]'
```

## Upgrading from 0.6.x to 0.7.0

0.7.0 removes the `"snippet"` mode, so first finish the
[0.6.x upgrade guide](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/blob/v0.6.0/README.md#upgrading-from-05x-to-060):
every pool and the bastion on `cloud_init = "iso"`, `private_key` removed. Coming from 0.5.x, go through 0.6.x.

Then point `source` at `v0.7.0`, delete every `cloud_init` line from `node_pools` and `bastion` and `private_key` from
`provider_credentials` (the plan names any that are left), and run `tofu init -upgrade`. The plan should show no
changes.

To go back to 0.6.x, point `source` back and add `cloud_init = "iso"` to every pool and the bastion again: 0.6.x
defaults to `"snippet"`, and its plan fails on pools built from an ISO.

## Provider lock file

Provider versions are pinned exactly in `required_providers`, and `examples/test` (the e2e root module) commits a `.terraform.lock.hcl`. On every PR push, `provider-lock.yml` runs `scripts/lock.sh` and pushes an updated lock file back to the PR when a pin changed. Renovate commits carry `[skip ci]`, so on Renovate PRs it runs once a maintainer pushes a commit to start CI. To regenerate locally: `scripts/lock.sh`.

## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_autoglue"></a> [autoglue](#requirement\_autoglue) | 0.10.12 |
| <a name="requirement_proxmox"></a> [proxmox](#requirement\_proxmox) | 0.125.0 |
| <a name="requirement_waggle"></a> [waggle](#requirement\_waggle) | 0.1.20 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_autoglue"></a> [autoglue](#provider\_autoglue) | 0.10.12 |
| <a name="provider_proxmox"></a> [proxmox](#provider\_proxmox) | 0.125.0 |
| <a name="provider_waggle"></a> [waggle](#provider\_waggle) | 0.1.20 |

## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_bastion_cloud_init"></a> [bastion\_cloud\_init](#module\_bastion\_cloud\_init) | git::https://github.com/GlueOps/opentofu-module-GlueKube-cloudinit.git | v0.2.0 |
| <a name="module_cluster_metadata"></a> [cluster\_metadata](#module\_cluster\_metadata) | git::https://github.com/GlueOps/opentofu-module-autoglue-metadata.git | v0.0.2 |
| <a name="module_node_pool"></a> [node\_pool](#module\_node\_pool) | ./modules/gluekube | n/a |
| <a name="module_waggle"></a> [waggle](#module\_waggle) | ./modules/waggle | n/a |

## Resources

| Name | Type |
|------|------|
| autoglue_cluster.cluster | resource |
| autoglue_cluster_bastion.bastion | resource |
| autoglue_cluster_captain_domain.domain | resource |
| autoglue_cluster_control_plane_record_set.ctrl_record | resource |
| autoglue_cluster_node_pools.autoglue_cluster_node_pools | resource |
| autoglue_domain.captain | resource |
| autoglue_record_set.cluster_record | resource |
| autoglue_server.bastion | resource |
| autoglue_ssh_key.bastion | resource |
| [proxmox_cloudinit_bootstrap.bastion](https://registry.terraform.io/providers/bpg/proxmox/0.125.0/docs/resources/cloudinit_bootstrap) | resource |
| [proxmox_virtual_environment_vm.bastion](https://registry.terraform.io/providers/bpg/proxmox/0.125.0/docs/resources/virtual_environment_vm) | resource |
| waggle_placements.bastion | resource |
| waggle_slots.available_slots | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_autoglue"></a> [autoglue](#input\_autoglue) | Configuration for the AutoGlue platform integration, including cluster naming, credentials, and Route53 DNS settings. | <pre>object({<br/>    autoglue_cluster_name = string<br/><br/>    credentials = object({<br/>      autoglue_key        = string<br/>      autoglue_org_secret = string<br/>      base_url            = string<br/>    })<br/><br/>    route_53_config = object({<br/>      aws_region    = string<br/>      domain_name   = string<br/>      zone_id       = string<br/>      credential_id = string<br/>    })<br/>  })</pre> | n/a | yes |
| <a name="input_bastion"></a> [bastion](#input\_bastion) | Bastion configuration. | <pre>object({<br/>    create           = optional(bool, true)<br/>    waggle_slot_name = string<br/>    cloud_init       = optional(string) # removed in 0.7.0; kept only to reject it<br/>  })</pre> | n/a | yes |
| <a name="input_cluster_metadata"></a> [cluster\_metadata](#input\_cluster\_metadata) | Structured cluster metadata passed through to the autoglue-metadata module. All fields are required unless noted:<br/>  - calico\_network\_calico\_cidr: CIDR block for the Calico pod network (e.g. "10.244.0.0/16").<br/>  - network\_service\_cidr:       CIDR block for Kubernetes services (e.g. "10.96.0.0/12").<br/>  - cloud:                      Target cloud provider. One of: "aws", "proxmox", "hetzner".<br/>  - cloud\_vars:                 Optional map of cloud-specific overrides. When cloud is "proxmox",<br/>                                "calico\_node\_address\_autodetection\_v4" is required. | <pre>object({<br/>    calico_network_calico_cidr = string<br/>    network_service_cidr       = string<br/>    cloud                      = string<br/>    cloud_vars                 = optional(map(string), {}) # Holds the cloud-specific overrides<br/>  })</pre> | n/a | yes |
| <a name="input_gluekube_docker_image"></a> [gluekube\_docker\_image](#input\_gluekube\_docker\_image) | n/a | `string` | `"ghcr.io/glueops/gluekube"` | no |
| <a name="input_gluekube_docker_tag"></a> [gluekube\_docker\_tag](#input\_gluekube\_docker\_tag) | n/a | `string` | `"v1.34.11-gluekube.9"` | no |
| <a name="input_node_pools"></a> [node\_pools](#input\_node\_pools) | n/a | <pre>list(object({<br/>    name                   = string<br/>    node_count             = number<br/>    role                   = string<br/>    subnet                 = optional(string, "public")<br/>    kubernetes_labels      = optional(map(string), {})<br/>    kubernetes_annotations = optional(map(string), {})<br/>    kubernetes_taints = list(object({<br/>      key    = string<br/>      value  = string<br/>      effect = string<br/>    }))<br/>    attached         = optional(bool, true)<br/>    waggle_slot_name = string<br/>    cloud_init       = optional(string) # removed in 0.7.0; kept only to reject it<br/>  }))</pre> | n/a | yes |
| <a name="input_provider_credentials"></a> [provider\_credentials](#input\_provider\_credentials) | n/a | <pre>object({<br/>    name        = string<br/>    endpoint    = string<br/>    api_token   = optional(string)<br/>    insecure    = optional(bool, false)<br/>    private_key = optional(string) # removed in 0.7.0; kept only to reject it<br/>  })</pre> | n/a | yes |
| <a name="input_proxmox_config"></a> [proxmox\_config](#input\_proxmox\_config) | Proxmox infrastructure configuration including network bridges. | <pre>object({<br/>    networks = object({<br/>      public = object({<br/>        name = string<br/>      })<br/>      private = object({<br/>        name    = string<br/>        vlan_id = optional(number)<br/>      })<br/>      nat = object({<br/>        name    = string<br/>        vlan_id = optional(number)<br/>      })<br/>    })<br/>  })</pre> | n/a | yes |
| <a name="input_waggle_api_key"></a> [waggle\_api\_key](#input\_waggle\_api\_key) | n/a | `string` | `null` | no |
| <a name="input_waggle_datacenter_id"></a> [waggle\_datacenter\_id](#input\_waggle\_datacenter\_id) | n/a | `string` | `null` | no |
| <a name="input_waggle_endpoint"></a> [waggle\_endpoint](#input\_waggle\_endpoint) | n/a | `string` | `null` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
