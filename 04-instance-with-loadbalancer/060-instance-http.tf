resource "scaleway_instance_ip" "public_http" {
  for_each = var.http_instance_names
}

resource "scaleway_instance_server" "http" {
  for_each          = var.http_instance_names
  name              = each.key
  type              = "DEV1-S"
  image             = data.scaleway_marketplace_image.ubuntu.id
  ip_id             = scaleway_instance_ip.public_http[each.key].id
  security_group_id = scaleway_instance_security_group.web.id

  user_data = {
    cloud-init = file("scripts/first-boot-http.sh")
  }

  private_network {
    pn_id = scaleway_vpc_private_network.http.id
  }

  depends_on = [scaleway_iam_ssh_key.user_key]
}
