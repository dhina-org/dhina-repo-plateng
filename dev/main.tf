module "base_infra" {
  source = "../modules"
  rgname = var.devrgname
  tags = var.tags
}