resource "scaleway_autoscaling_instance_group" "http" {
  name        = "http-asg"
  template_id = scaleway_autoscaling_instance_template.http.id
  tags        = ["http-asg"]

  capacity {
    max_replicas   = tonumber(var.autoscaling_http["max_size"])
    min_replicas   = tonumber(var.autoscaling_http["min_size"])
    cooldown_delay = 300
  }

  load_balancer {
    id                 = scaleway_lb.http.id
    backend_ids        = [scaleway_lb_backend.http.id]
    private_network_id = scaleway_vpc_private_network.http.id
  }

  delete_servers_on_destroy = true
}

resource "scaleway_autoscaling_instance_group" "db" {
  name        = "db-asg"
  template_id = scaleway_autoscaling_instance_template.db.id
  tags        = ["db-asg"]

  capacity {
    max_replicas   = tonumber(var.autoscaling_db["max_size"])
    min_replicas   = tonumber(var.autoscaling_db["min_size"])
    cooldown_delay = 300
  }

  load_balancer {
    id                 = scaleway_lb.db.id
    backend_ids        = [scaleway_lb_backend.db.id]
    private_network_id = scaleway_vpc_private_network.db.id
  }

  delete_servers_on_destroy = true
}
