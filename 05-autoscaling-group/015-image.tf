data "scaleway_marketplace_image" "ubuntu" {
  label         = "ubuntu_noble"
  instance_type = var.node_type
  image_type    = "instance_sbs"
}
