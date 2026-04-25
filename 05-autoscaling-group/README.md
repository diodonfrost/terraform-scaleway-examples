# How to

![instance with autoscaling](../img/05-autoscaling-group.png "instance with autoscaling")

This stack uses the native Scaleway autoscaling service (`scaleway_autoscaling_instance_group`). A `scaleway_autoscaling_instance_template` defines what each replica looks like, the group enforces `min_replicas` / `max_replicas`, and `scaleway_autoscaling_instance_policy` resources trigger scale up/down based on CPU metrics. Replicas are auto-registered into a Scaleway Load Balancer backend as they spawn.

### Bootstrap snapshot

The autoscaling template needs a bootable SBS snapshot as its boot volume source — Scaleway has no primitive that turns a marketplace image directly into a snapshot. So this stack first boots a small source instance from the marketplace image, snapshots its SBS root volume, and points the templates at that snapshot. The source instance keeps running for the lifetime of the stack (~€3-4/month for PLAY2-MICRO if left up). Tear down with `terraform destroy` when done.

### Create stack

```
terraform apply
```

This script will create:
-   1 vpc
-   2 subnet
-   1 source instance (boots once, used to seed the bootstrap snapshot)
-   1 block snapshot (SBS, used as boot source for replicas)
-   2 autoscaling instance templates (http, db)
-   2 load balancer (one per group, attached to the private network)
-   2 autoscaling instance group (http, db) with `delete_servers_on_destroy = true`
-   2 scaling policies (CPU based, on the http group)

### Notes

-   No security group is attached to the templates: the Scaleway autoscaling API currently rejects custom SG IDs ("bad security group ID"). Replicas inherit the project's default security group. Tighten via cloud-init (iptables / ufw) if needed.
-   The source instance is the seed for the snapshot and could be parked stopped after the first apply to cut compute cost; this stack leaves it running to keep the Terraform flow declarative.

### Delete stack

```
terraform destroy
```

`delete_servers_on_destroy = true` on each group ensures replicas are torn down with the group.
