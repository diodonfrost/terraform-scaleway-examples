resource "scaleway_vpc" "terraform" {
  name = "vpc_http"
  tags = ["vpc_http"]
}

resource "scaleway_vpc_private_network" "http" {
  name   = var.network_http["subnet_name"]
  vpc_id = scaleway_vpc.terraform.id
  ipv4_subnet {
    subnet = var.network_http["cidr"]
  }
  tags = [var.network_http["subnet_name"]]
}

resource "scaleway_vpc_private_network" "db" {
  name   = var.network_db["subnet_name"]
  vpc_id = scaleway_vpc.terraform.id
  ipv4_subnet {
    subnet = var.network_db["cidr"]
  }
  tags = [var.network_db["subnet_name"]]
}
