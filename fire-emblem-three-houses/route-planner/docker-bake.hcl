group "default" {
  targets = ["app"]
}

target "app" {
  context    = "."
  dockerfile = "Dockerfile"
  tags       = ["fe3h-planner:latest"]
  output     = ["type=docker"]
}
