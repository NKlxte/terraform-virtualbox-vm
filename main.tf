terraform {
  required_providers {
    virtualbox = {
      source  = "terra-farm/virtualbox"
      version = "0.2.2-alpha.1"
    }
  }
}

provider "virtualbox" {}

resource "virtualbox_vm" "vm1" {
  name   = "ubuntu_vm"
  image  = "http://localhost:8080/bionic-server-clouding-amd64-vagrant.box"
  cpus   = 1
  memory = "512 mib"
  status = "running"
}
