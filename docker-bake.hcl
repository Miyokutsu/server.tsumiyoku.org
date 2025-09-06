group "default" {
  targets = ["gov", "wiki"]
}

target "gov" {
  context = "."
  dockerfile = "apps/gov/Dockerfile"
  tags = ["tsumiyoku/gov:latest"]
}

target "world" {
  context = "."
  dockerfile = "apps/wiki/Dockerfile"
  tags = ["tsumiyoku/wiki:latest"]
}