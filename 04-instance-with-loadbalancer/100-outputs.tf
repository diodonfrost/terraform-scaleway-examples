output "http_ip" {
  value = {
    for instance in scaleway_instance_server.http :
    instance.id => try([for ip in instance.private_ips : ip.address if length(regexall(":", ip.address)) == 0][0], null)
  }
}

output "db_ip" {
  value = {
    for instance in scaleway_instance_server.db :
    instance.id => try([for ip in instance.private_ips : ip.address if length(regexall(":", ip.address)) == 0][0], null)
  }
}

output "lb_hostname_http" {
  value = scaleway_lb_ip.http.ip_address
}

output "lb_hostname_db" {
  value = scaleway_lb_ip.db.ip_address
}
