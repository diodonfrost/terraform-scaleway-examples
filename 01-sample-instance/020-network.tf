resource "scaleway_vpc" "terraform" {
  name = "vpc-http"
}

resource "scaleway_vpc_private_network" "http" {
  name   = "subnet-http"
  vpc_id = scaleway_vpc.terraform.id
  ipv4_subnet {
    subnet = var.network_http["cidr"]
  }
}
