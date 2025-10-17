locals {
  agent_version = var.use_latest_agent_version ? null : var.komodor_agent_version
}

resource "helm_release" "komodor-agent" {
  chart = "komodor-agent"
  repository = "https://helm-charts.komodor.io"
  name  = "komodor-agent"
  reuse_values = true
  # If a specific version is provided, use it; otherwise, default to the latest stable release.
  version = local.agent_version
  values = [templatefile("${path.module}/values.yaml.tftpl", {
    api_key =  jsondecode(data.http.cluster-bootstrap-token.response_body).apiKey
    cluster_name = var.cluster_name
  })]
}