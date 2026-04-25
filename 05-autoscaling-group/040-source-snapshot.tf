resource "scaleway_instance_ip" "source" {
  tags = ["asg-source"]
}

resource "scaleway_instance_server" "source" {
  name  = "asg-source"
  type  = var.node_type
  image = data.scaleway_marketplace_image.ubuntu.id
  ip_id = scaleway_instance_ip.source.id
  tags  = ["asg-source"]

  root_volume {
    volume_type = "sbs_volume"
    size_in_gb  = 20
  }
}

resource "scaleway_block_snapshot" "boot" {
  name      = "asg-boot-snapshot"
  volume_id = scaleway_instance_server.source.root_volume[0].volume_id
  tags      = ["asg-boot-snapshot"]
}
