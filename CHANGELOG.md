# Changelog

## [0.11.1](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.11.0...v0.11.1) (2026-12-16)


### Documentation

* reference calico_config from the captain tfvars in the example ([#104](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/104)) ([8d14c03](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/8d14c03a7e0e56a3c23875da3ceb7d4840830b33))

## [0.11.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.10.0...v0.11.0) (2026-12-11)


### Features

* configurable file format for the bastion and node pool disks ([#98](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/98)) ([cc1d719](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/cc1d7196d3fd71669e8f176a2397eacadd3d11fc))

## [0.10.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.9.0...v0.10.0) (2026-12-11)


### Features

* configurable datastore for the cloud-init seed ISO ([#96](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/96)) ([fb28799](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/fb2879968c8d66893329a755ec47a2f2ef69a875))

## [0.9.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.8.0...v0.9.0) (2026-12-11)


### Features

* configurable datastore for the bastion and node pool disks ([#94](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/94)) ([7258500](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/72585002e88009392a756b8979b03b17415fbbcd))

## [0.8.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.7.0...v0.8.0) (2026-12-10)


### Features

* **deps:** update glueops/github-actions-gluekube-e2e action to v1.3.0 ([#87](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/87)) ([c0b96f0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/c0b96f06596bc16f3ed6e5995d327b5c9bfba070))
* optional fixed MAC for the public NIC of the bastion and public pools ([#90](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/90)) ([eaa6b22](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/eaa6b223d91d32b0a5605562d812ead1cecb467c))


### Continuous Integration

* commit the e2e provider lock file and regenerate it on pull requests ([#91](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/91)) ([2c7b2fe](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/2c7b2fe4dd0ac1cf96c5d8339f74de493d018629))

## [0.7.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.6.0...v0.7.0) (2026-12-08)


### ⚠ BREAKING CHANGES

* cloud_init and provider_credentials.private_key are removed. Finish the 0.6.x upgrade guide first (every pool and the bastion on "iso", no private_key), then follow "Upgrading from 0.6.x to 0.7.0" in the README.

### Features

* remove snippet cloud-init mode ([#74](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/74)) ([fa6068a](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/fa6068ac6b36e4f4d07d431b436ebdbb2ff56418))

## [0.6.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.5.0...v0.6.0) (2026-12-08)


### Features

* add per-pool cloud_init = "iso" ([#65](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/65)) ([1fc4d72](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/1fc4d725f71b1cdbeb34d298adfd618fa596d3ae))


### Bug Fixes

* bump bpg/proxmox to 0.125.0 and catch VMs stuck in "lock: create" ([#84](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/84)) ([dd35210](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/dd35210792ec4c2b1b2213a4b23edec81a134705))
* force-stop bastion VM on destroy ([#88](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/88)) ([252fb48](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/252fb48119c1bf560fe7214f981a19920ca00315))


### Miscellaneous Chores

* bump e2e version ([#86](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/86)) ([1a4f977](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/1a4f97756bcddff4da05b5cde529df1f16002ac3))

## [0.5.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.4.0...v0.5.0) (2026-11-23)


### Features

* use shared cloud-init module; disable auto-updates and always reboot after upgrade ([#76](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/76)) ([bfa5977](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/bfa5977d3fc34a4dce4b361d36171eaf8d268eec))


### Miscellaneous Chores

* drop config:recommended from renovate.json ([#62](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/62)) ([e9cb05f](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/e9cb05f35b4a22a0e69351c02bd29552a6e1f0ec))

## [0.4.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.3.7...v0.4.0) (2026-10-16)


### Features

* add test-upgrade workflow covering the GlueKube upgrade path ([#43](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/43)) ([1d5de22](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/1d5de22a5e3bda53ea035bb1b30bab9ac32fb74c))
* add worker & master nodepool rotation aftet the upgrade process ([#47](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/47)) ([ef6cb27](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/ef6cb27862217fd697993df553dc3bfe1abd1517))
* added a toggle for the bastion ([#46](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/46)) ([c1e5da3](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/c1e5da3c891e1d607990bfcfe5f4624aae07fb54))


### Bug Fixes

* bump github-actions-gluekube-e2e to v1.1.1 to retry failed bastions ([#49](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/49)) ([89a502a](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/89a502a5952d9f5d184ce4a9cf90173cc22271d2))


### Miscellaneous Chores

* bumped the default gluekube tag version ([#48](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/48)) ([b1385df](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/b1385dfbf2b4813a7d2b6cda8ef440601266adda))
* update gluekube to latest version ([#54](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/54)) ([aac07ad](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/aac07ade85cc73e8b187086ef062d51353f4fdad))
* update gluekube version to latest ([#56](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/56)) ([70eaf97](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/70eaf971f34f9723822aec01845dc6e34e085cd9))
* update to latest tag of gluekube ([#53](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/53)) ([916d764](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/916d764c14d17a500bc4055e53f58d832579105a))


### Continuous Integration

* detach the rotated-out master pool before deleting it ([#59](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/59)) ([d7f37f1](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/d7f37f11c55396acf5ef8c9dab53ab691c1878e2))

## [0.3.7](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.3.6...v0.3.7) (2026-08-31)


### Bug Fixes

* remove old properties and leave waggle integration only ([#41](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/41)) ([8c836b7](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/8c836b71b87f10af456d5182e89d8782ea0196b2))

## [0.3.6](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.3.5...v0.3.6) (2026-08-28)


### Miscellaneous Chores

* adding new lines to .gitignore ([#39](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/39)) ([0410080](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/0410080156f0730e185268c27edb25c6a742031f))

## [0.3.5](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.3.0...v0.3.5) (2026-08-28)


### Features

* trigger new release ([#38](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/38)) ([35dfcfa](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/35dfcfa7ca96542563ea26e87474907bf96f3b77))


### Bug Fixes

* add passwd -d for the cloud-init ([bee39d0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/bee39d069024f20b7ac29c6e121db2b0e8927a84))
* added waggle nuke ([8972399](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/8972399cf8af660ec280e4184cae3242402afdaa))
* cloud init provoking a destroy once upgrading from v0.2.2 ([#35](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/35)) ([4c01a92](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/4c01a92712b282b67dd4c419802999abb818538e))
* set ballooning default to false ([f7e8c3b](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/f7e8c3ba46084db74a0f74de6be163af41645da0))

## [0.3.0](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/compare/v0.2.1...v0.3.0) (2026-08-03)


### Features

* made bastion as optional to integrate with autoglue ([6325f9f](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/6325f9f2aecbb79621fc3fc7e4c97cdfc12e7cc4))
* move autoglue/proxmox action under separate repo ([b2d4cc1](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/b2d4cc15e94a919acbd95f88bdb4e0da05f562b7))


### Bug Fixes

* add available_nodes ([cb19e6c](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/cb19e6c6404a52d92e86c040d37d0c15ecdf2f4b))
* add e2e-test for gluekube-autoglue ([5d18fbf](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/5d18fbf66cc908530fd23ebe0aa3fbbdc6ea79b4))
* add exit node ([d44d7b4](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/d44d7b4500d98d1aa8a6f21517c34730fefea70d))
* added autoglue nuke ([ce7f686](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/ce7f686ba3893b9a439684855d7a2a23ce77a4f6))
* added nuke for proxmox ([16b5314](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/16b5314ea8d88a317fa15f7a8f6ff5b3f8d2d46f))
* added schedule ([8547f0f](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/8547f0f250619e9f55f828bbfabce2255bd54bdc))
* changed ref to main ([4bf05b6](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/4bf05b6df338bfd0f8ae88613bcbdffc15a6d093))
* continue on error on tofu destroy ([b22f6f7](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/b22f6f7880e05554d33917eabcb8e28f144673a3))
* dns ([d43695c](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/d43695c95d32a03587154a4bc601edd64efba4be))
* e2e ([1e6b791](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/1e6b7912613c3b8fe127cd5359f821aaeeb8cd4c))
* e2e-test changed example variables.tf ([ab8919c](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/ab8919c219676144608a96b5053dd3098c4e37ce))
* gluekube tag ([512ed22](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/512ed222666bea6b0e3df76ca1ac347c31aa5157))
* gluekube_tag ([729fbb9](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/729fbb938165c06c3ec27453e2370bbbb262629b))
* jq parsing error ([a117442](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/a117442d1acdecf0b964e2792fcd6d7779657cc8))
* piepline and cloud-init ([cabddca](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/cabddca6bd9adc4c6c6effc5cfcaef41c65a665c))
* pipeline ([bfff7f7](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/bfff7f7b0e97df72ad0532f2471b0731f8db0c9f))
* provider creds ([87d7559](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/87d75595dcf5817aa8b55657049a7deca7b5c1d8))
* remove ssh pass auth ([0ac302c](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/0ac302c83501515ea21d893bb36d6ed9ae74f824))
* removed exit node ([9a7e72f](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/9a7e72f5835625058d9b7fdd154ad6fcf1df9215))
* revert back exit node ([355a821](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/355a821c4b961c16cbc8d464f12d97f525720d0a))
* test ([9ec5e14](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/9ec5e149331d4ff66707d2f74a4c3a40086ec029))
* test-apply ([0550d75](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/0550d75c24132ff750c24bd43de606be3fc10020))
* test-apply with cluster healthcheck ([940a0ab](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/940a0ab0731265e14237a09bbf799fc64eb0cad3))
* variables.tf ([8c4bdf1](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/8c4bdf159d9730c2e10d56436642f67229b2b6b4))
* workflow ([aeb36aa](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/aeb36aaf2345683b6b6d1dd9076dc06778654532))
* workflow ([7aea3de](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/7aea3de4523269cc85711f5d46bf8dd076dd35ad))
* workflow to always run apply ([350a33c](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/350a33cec06476326c773b12b3a737ff4021aa55))


### Miscellaneous Chores

* add Apache-2.0 LICENSE ([#30](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/issues/30)) ([20b9031](https://github.com/GlueOps/opentofu-module-GlueKube-Proxmox/commit/20b903160a392177e10dbd9e9e467aba869b8f95))
