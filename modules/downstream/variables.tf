locals {
  ubuntu_mirror    = "http://fr.archive.ubuntu.com/ubuntu/"
  ubuntu_version   = "26.04"
  ubuntu_name      = "resolute"
  clone            = "ubuntu-${local.ubuntu_version}-cloudinit"
  master_disk      = "30G"
  worker_disk      = "60G"
  storage          = var.is_prod ? "mypool" : "local-lvm"
  pxdata_disk      = "50G"
  pxmetadata_disk  = "64G"
  k8s_masters_list = join(" ", [for k8s_master in var.k8s_masters : k8s_master.ip])
  k8s_workers_list = join(" ", [for k8s_worker in var.k8s_workers : k8s_worker.ip])
  cluster_type     = "downstream"
  clusters_list    = join(" ", tolist(data.terraform_remote_state.rancher.outputs.downstream_clusters))
}

variable "region" {
  type        = string
  description = "region"
}

variable "bucket" {
  type        = string
  description = "bucket"
}

variable "key_certificate" {
  type        = string
  description = "bucket certificate key"
}

variable "key_upstream" {
  type        = string
  description = "bucket upstream key"
}

variable "key_rancher" {
  type        = string
  description = "bucket rancher key"
}

variable "ceph_user_id" {
  type        = string
  description = "ceph user id"
}

variable "cephfs_secret" {
  type        = string
  description = "cephfs secret"
  sensitive   = true
}

variable "nameserver" {
  type        = string
  description = "nameserver"
}

variable "gateway" {
  type        = string
  description = "gateway"
}

variable "public_ssh_key" {
  type        = string
  description = "public ssh key"
}

variable "pm_api_url" {
  type        = string
  description = "pm api url"
}

variable "pm_user" {
  type        = string
  description = "pm user"
}

variable "pm_password" {
  type        = string
  description = "Proxmox API password"
  sensitive   = true
}

# Must list the same clusters as `downstream_clusters` in the 05-rancher layer.
# It cannot be derived from remote state: provider for_each keys have to be
# resolvable before any data source is read.
variable "provider_clusters" {
  type        = set(string)
  description = "downstream cluster names, used to expand the kubernetes provider"
}

variable "is_prod" {
  type        = bool
  description = "is this a production environment?"
}

variable "k8s_masters" {
  type = list(object({
    name        = string
    vmid        = number
    ip          = string
    cidr_prefix = number
    target_node = string
    cluster     = string
    cores       = number
    memory      = number
  }))
}

variable "k8s_workers" {
  type = list(object({
    name        = string
    vmid        = number
    ip          = string
    cidr_prefix = number
    target_node = string
    cluster     = string
    cores       = number
    memory      = number
  }))
}
