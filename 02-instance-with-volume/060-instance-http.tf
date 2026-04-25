resource "scaleway_instance_ip" "public_http" {}

resource "scaleway_instance_server" "http" {
  name              = "http-instance"
  type              = "DEV1-S"
  image             = data.scaleway_marketplace_image.ubuntu.id
  ip_id             = scaleway_instance_ip.public_http.id
  security_group_id = scaleway_instance_security_group.web.id

  root_volume {
    size_in_gb  = 20
    volume_type = "l_ssd"
  }

  user_data = {
    cloud-init = file("scripts/first-boot.sh")
  }

  private_network {
    pn_id = scaleway_vpc_private_network.http.id
  }

  depends_on = [scaleway_iam_ssh_key.user_key]
}
