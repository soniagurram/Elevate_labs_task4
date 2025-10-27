terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

# Pulling Nginx image
resource "docker_image" "nginx_image" {
  name = "nginx:latest"
}

# Creating container using the image
resource "docker_container" "nginx_container" {
  name  = "nginx-container"
  image = docker_image.nginx_image.name
  ports {
    internal = 80
    external = 8082
  }
}
