data "http" "cluster-bootstrap-token" {
  url = "https://api.komodor.com/mgmt/v1/integrations/kubernetes"
  method = "POST"
  request_headers = {
    accept = "application/json"
    accept-language = "en-US"
    x-api-key: var.komodor_account_api_key
    content-type = "application/json"
  }
  request_body = jsonencode({
    "clusterName": var.cluster_name
  })
}