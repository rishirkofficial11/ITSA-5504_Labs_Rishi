terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
}

provider "docker" {}

resource "docker_image" "module8_lab" {
  name = "module8-lab:latest"
  build {
    context = path.module
  }
}

resource "docker_container" "module8_lab_container" {
  name  = "module8-lab-container"
  image = docker_image.module8_lab.image_id

  ports {
    internal = 5000
    external = 5000
  }
}