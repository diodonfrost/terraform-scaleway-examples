output "http_hostname" {
  value = scaleway_instance_ip.public_http.address
}

output "db_hostname" {
  value = scaleway_instance_ip.public_db.address
}
