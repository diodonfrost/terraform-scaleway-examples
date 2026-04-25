resource "scaleway_block_volume" "db" {
  iops       = 5000
  size_in_gb = 15
}

resource "scaleway_instance_ip" "public_db" {}

resource "scaleway_instance_server" "db" {
  name              = "db-instance"
  type              = "DEV1-S"
  image             = data.scaleway_marketplace_image.ubuntu.id
  ip_id             = scaleway_instance_ip.public_db.id
  security_group_id = scaleway_instance_security_group.db.id

  additional_volume_ids = [scaleway_block_volume.db.id]

  user_data = {
    cloud-init = file("scripts/first-boot.sh")
  }

  private_network {
    pn_id = scaleway_vpc_private_network.http.id
  }

  depends_on = [scaleway_iam_ssh_key.user_key]
}
