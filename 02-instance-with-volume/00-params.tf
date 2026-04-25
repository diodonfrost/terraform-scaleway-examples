variable "vpc_cidr" {
  default = "192.168.0.0/16"
}

variable "network_http" {
  default = {
    subnet_name = "subnet_http"
    cidr        = "192.168.1.0/24"
  }
}
