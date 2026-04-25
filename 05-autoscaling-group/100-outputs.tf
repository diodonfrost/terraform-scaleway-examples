output "lb_hostname_http" {
  value = scaleway_lb_ip.http.ip_address
}

output "lb_hostname_db" {
  value = scaleway_lb_ip.db.ip_address
}

output "asg_http_id" {
  value = scaleway_autoscaling_instance_group.http.id
}

output "asg_db_id" {
  value = scaleway_autoscaling_instance_group.db.id
}
