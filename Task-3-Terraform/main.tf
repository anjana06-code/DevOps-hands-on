
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/dockerDesktopLinuxEngine"
}

resource "docker_image" "node_app" {
  name         = "node:24-alpine"
  keep_locally = true
}

resource "docker_container" "terraform_app" {
  name  = "terraform-nodejs-app"
  image = docker_image.node_app.image_id

  ports {
    internal = 3000
    external = 3002
  }

  command = [
    "node",
    "-e",
    "require('http').createServer((req,res)=>res.end('Hello! Terraform deployed this Docker container.')).listen(3000,'0.0.0.0')"
  ]
}
