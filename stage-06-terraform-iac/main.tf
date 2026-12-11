terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = ">= 3.6.0"
    }
  }
}

provider "docker" {}

# 1. Isolated Docker Bridge Network
resource "docker_network" "tf_backend_net" {
  name = "terraform-devops-net"
}

# 2. Build Custom Python App Image from Stage 4 Dockerfile
resource "docker_image" "devops_app_image" {
  name = "terraform-devops-app:1.0"
  build {
    context    = "${path.module}/.."
    dockerfile = "stage-04-docker-containers/Dockerfile"
  }
}

# 3. Backend Python Container (Internal Network Only)
resource "docker_container" "web_app" {
  name    = "tf-devops-web-app"
  image   = docker_image.devops_app_image.image_id
  restart = "unless-stopped"

  networks_advanced {
    name    = docker_network.tf_backend_net.name
    aliases = ["web-app"]
  }
}

# 4. Pull Official Nginx Alpine Image & Launch Reverse Proxy
resource "docker_image" "nginx_image" {
  name         = "nginx:alpine"
  keep_locally = true
}

resource "docker_container" "nginx_proxy" {
  name    = "tf-devops-nginx-proxy"
  image   = docker_image.nginx_image.image_id
  restart = "unless-stopped"

  ports {
    internal = 80
    external = 8090
  }

  volumes {
    host_path      = abspath("${path.module}/../stage-04-docker-containers/nginx.conf")
    container_path = "/etc/nginx/conf.d/default.conf"
    read_only      = true
  }

  networks_advanced {
    name = docker_network.tf_backend_net.name
  }

  depends_on = [docker_container.web_app]
}
