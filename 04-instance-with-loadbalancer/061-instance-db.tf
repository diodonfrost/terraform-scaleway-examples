resource "scaleway_instance_server" "db" {
  for_each          = var.db_instance_names
  name              = each.key
  type              = "DEV1-S"
  image             = data.scaleway_marketplace_image.ubuntu.id
  security_group_id = scaleway_instance_security_group.db.id

  user_data = {
    cloud-init = file("scripts/first-boot-db.sh")
  }

  private_network {
    pn_id = scaleway_vpc_private_network.db.id
  }

  depends_on = [scaleway_iam_ssh_key.user_key]
}
