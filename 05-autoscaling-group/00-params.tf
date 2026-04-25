variable "vpc_cidr" {
  default = "192.168.0.0/16"
}

variable "network_http" {
  default = {
    subnet_name = "subnet_http"
    cidr        = "192.168.1.0/24"
  }
}

variable "autoscaling_http" {
  default = {
    desired_capacity = "2"
    max_size         = "5"
    min_size         = "2"
  }
}

variable "network_db" {
  default = {
    subnet_name = "subnet_db"
    cidr        = "192.168.2.0/24"
  }
}

variable "autoscaling_db" {
  default = {
    desired_capacity = "2"
    max_size         = "5"
    min_size         = "1"
  }
}

variable "node_type" {
  type    = string
  default = "PLAY2-MICRO"
}
