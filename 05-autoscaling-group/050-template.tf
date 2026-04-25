resource "scaleway_autoscaling_instance_template" "http" {
  name                = "asg-http-template"
  commercial_type     = var.node_type
  private_network_ids = [scaleway_vpc_private_network.http.id]
  public_ips_v4_count = 1
  cloud_init          = file("scripts/first-boot-http.sh")
  tags                = ["asg-http-template"]

  volumes {
    name        = "as-http-volume"
    volume_type = "sbs"
    boot        = true
    perf_iops   = 5000
    from_snapshot {
      snapshot_id = scaleway_block_snapshot.boot.id
    }
  }
}

resource "scaleway_autoscaling_instance_template" "db" {
  name                = "asg-db-template"
  commercial_type     = var.node_type
  private_network_ids = [scaleway_vpc_private_network.db.id]
  cloud_init          = file("scripts/first-boot-db.sh")
  tags                = ["asg-db-template"]

  volumes {
    name        = "as-db-volume"
    volume_type = "sbs"
    boot        = true
    perf_iops   = 5000
    from_snapshot {
      snapshot_id = scaleway_block_snapshot.boot.id
    }
  }
}
