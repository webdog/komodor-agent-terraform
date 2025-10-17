variable "komodor_account_api_key" {
    description = "Komodor token"
    type        = string
}

variable "komodor_account_id" {
    description = "Komodor Account ID"
    type        = string
}

variable "cluster_name" {
    description = "Kubernetes cluster name"
    type        = string
}



variable "use_latest_agent_version" {
    default = true
}

variable "komodor_agent_version" {
    nullable = true
}

variable "kubeconfig" {}