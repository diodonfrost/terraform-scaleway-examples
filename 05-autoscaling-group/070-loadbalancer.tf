resource "scaleway_lb_ip" "http" {}

resource "scaleway_lb" "http" {
  name   = "http-lb"
  type   = "lb-s"
  ip_ids = [scaleway_lb_ip.http.id]
  tags   = ["http-lb"]

  private_network {
    private_network_id = scaleway_vpc_private_network.http.id
  }
}

resource "scaleway_lb_backend" "http" {
  lb_id            = scaleway_lb.http.id
  name             = "http-backend"
  forward_protocol = "tcp"
  forward_port     = 80
  proxy_protocol   = "none"
}

resource "scaleway_lb_frontend" "http" {
  lb_id        = scaleway_lb.http.id
  backend_id   = scaleway_lb_backend.http.id
  name         = "http-frontend"
  inbound_port = 80
}

resource "scaleway_lb_ip" "db" {}

resource "scaleway_lb" "db" {
  name   = "db-lb"
  type   = "lb-s"
  ip_ids = [scaleway_lb_ip.db.id]
  tags   = ["db-lb"]

  private_network {
    private_network_id = scaleway_vpc_private_network.db.id
  }
}

resource "scaleway_lb_backend" "db" {
  lb_id            = scaleway_lb.db.id
  name             = "db-backend"
  forward_protocol = "tcp"
  forward_port     = 3306
  proxy_protocol   = "none"
}

resource "scaleway_lb_frontend" "db" {
  lb_id        = scaleway_lb.db.id
  backend_id   = scaleway_lb_backend.db.id
  name         = "db-frontend"
  inbound_port = 3306
}
