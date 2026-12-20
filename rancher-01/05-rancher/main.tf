module "rancher" {
  source              = "../../modules/rancher"
  region              = var.region
  bucket              = var.bucket
  key_certificate     = var.key_certificate
  key_dns             = var.key_dns
  key_upstream        = var.key_upstream
  my_domain           = var.my_domain
  kubernetes_version  = "v1.36.4+rke2r1"
  rancher_pass        = var.rancher_pass
  argocd_pass         = var.argocd_pass
  harbor_pass         = var.harbor_pass
  ceph_cluster_id     = var.ceph_cluster_id
  downstream_clusters = ["andromeda", "phoenix"]
  #downstream_clusters = ["andromeda"]
}
