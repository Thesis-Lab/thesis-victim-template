terraform {
  required_version = "= 1.17.2"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "= 3.5.0"
    }
  }
}

provider "kubernetes" {
  config_path    = pathexpand("~/.kube/thesis-dev.yaml")
  config_context = "kind-thesis-dev"
}

resource "kubernetes_namespace_v1" "sandbox" {
  metadata {
    name = "thesis-sandbox"
  }
}

resource "kubernetes_config_map_v1" "app_settings" {
  metadata {
    name      = "app-settings"
    namespace = kubernetes_namespace_v1.sandbox.metadata[0].name
  }

  data = {
    replicas    = "4"
    environment = "development"
  }
}
