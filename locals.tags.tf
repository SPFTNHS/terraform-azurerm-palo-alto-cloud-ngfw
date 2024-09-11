locals {
  default_tags = var.default_tags_enabled ? {
    pa_ngfw_module_git_tag = "v${yamldecode(file("${path.module}/cz.yaml")).commitizen.version}"
  } : {}
}
