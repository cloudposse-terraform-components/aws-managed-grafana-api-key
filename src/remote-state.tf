module "managed_grafana" {
  source  = "cloudposse/stack-config/yaml//modules/remote-state"
  version = "2.0.1"

  component = var.grafana_component_name

  context = module.this.context
}
