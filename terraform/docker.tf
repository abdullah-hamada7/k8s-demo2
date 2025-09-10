resource "docker_image" "myapp" {
  name         = "abdullahhamada7/k8s-python-app"
  keep_locally = false
}

resource "docker_container" "myapp" {
  image = docker_image.myapp.name
  
  name  = "app"
  ports {
    internal = 80
    external = 8030
  }
}