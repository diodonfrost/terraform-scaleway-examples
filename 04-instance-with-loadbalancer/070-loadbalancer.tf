resource "scaleway_lb_ip" "http" {}

resource "scaleway_lb" "http" {
  name   = "http-lb"
  type   = "LB-S"
  ip_ids = [scaleway_lb_ip.http.id]
}

resource "scaleway_lb_backend" "http" {
  lb_id            = scaleway_lb.http.id
  name             = "http-lb-target-group"
  forward_protocol = "tcp"
  forward_port     = 80
  server_ips = [
    for instance in scaleway_instance_server.http :
    [for ip in instance.private_ips : ip.address if length(regexall(":", ip.address)) == 0][0]
  ]
}

resource "scaleway_lb_frontend" "http" {
  lb_id        = scaleway_lb.http.id
  backend_id   = scaleway_lb_backend.http.id
  name         = "http-lb-frontend"
  inbound_port = 80
}

resource "scaleway_lb_ip" "db" {}

resource "scaleway_lb" "db" {
  name   = "db-lb"
  type   = "LB-S"
  ip_ids = [scaleway_lb_ip.db.id]
}

resource "scaleway_lb_backend" "db" {
  lb_id            = scaleway_lb.db.id
  name             = "db-lb-target-group"
  forward_protocol = "tcp"
  forward_port     = 3306
  server_ips = [
    for instance in scaleway_instance_server.db :
    [for ip in instance.private_ips : ip.address if length(regexall(":", ip.address)) == 0][0]
  ]
}

resource "scaleway_lb_frontend" "db" {
  lb_id        = scaleway_lb.db.id
  backend_id   = scaleway_lb_backend.db.id
  name         = "db-lb-frontend"
  inbound_port = 3306
}
