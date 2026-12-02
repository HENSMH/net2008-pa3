terraform {
  required_version = ">= 1.5.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "pa3_net" {
  name = "pa3-net"
}

resource "docker_volume" "pa3_out" {
  name = "pa3-out"
}

resource "docker_container" "pa3_app" {
  name     = "pa3-app"
  image    = "net2008-pa3:1.0"
  must_run = false

  command = ["/data/access.log", "/out"]

  labels {
    label = "owner"
    value = var.student_id_last4
  }

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  volumes {
    volume_name    = docker_volume.pa3_out.name
    container_path = "/out"
  }

  volumes {
    host_path      = abspath("${path.module}/../data")
    container_path = "/data"
    read_only      = true
  }

  depends_on = [
    docker_network.pa3_net,
    docker_volume.pa3_out
  ]
}

resource "docker_container" "pa3_report" {
  name    = "pa3-report"
  image   = "debian:bookworm-slim"
  command = ["sleep", "infinity"]

  labels {
    label = "owner"
    value = var.student_id_last4
  }

  ports {
    internal = 80
    external = var.report_port
  }

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  volumes {
    volume_name    = docker_volume.pa3_out.name
    container_path = "/out"
  }

  depends_on = [
    docker_network.pa3_net,
    docker_volume.pa3_out,
    docker_container.pa3_app
  ]
}