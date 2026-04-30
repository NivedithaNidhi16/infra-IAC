locals {
  frontend_port_name            = "http-port"
  frontend_ip_config_name       = "agw-frontend-ip"
  backend_address_pool_name_api = "backend-pool-api"
  backend_address_pool_name_web = "backend-pool-web"
  http_setting_name             = "agw-http-setting"
  listener_name                 = "agw-http-listener"
  request_routing_rule_name_web = "routing-rule-web"
  url_path_map_name             = "url-path-map"
}

resource "azurerm_application_gateway" "main" {
  name                = "${var.project_name}-agw"
  location            = var.location
  resource_group_name = var.resource_group_name
  tags                = var.tags
  force_firewall_policy_association = false

  sku {
    name     = "Standard_v2"
    tier     = "Standard_v2"
    capacity = 1
  }

  gateway_ip_configuration {
    name      = "agw-ip-config"
    subnet_id = var.subnet_agw_id
  }

  frontend_port {
    name = local.frontend_port_name
    port = 80
  }

  frontend_ip_configuration {
    name                 = local.frontend_ip_config_name
    public_ip_address_id = azurerm_public_ip.agw.id
  }

  backend_address_pool {
    name = local.backend_address_pool_name_api
  }

  backend_address_pool {
    name = local.backend_address_pool_name_web
  }

  backend_http_settings {
    name                  = local.http_setting_name
    cookie_based_affinity = "Disabled"
    port                  = 80
    protocol              = "Http"
    request_timeout       = 30
  }

  http_listener {
    name                           = local.listener_name
    frontend_ip_configuration_name = local.frontend_ip_config_name
    frontend_port_name             = local.frontend_port_name
    protocol                       = "Http"
  }

  url_path_map {
    name                               = local.url_path_map_name
    default_backend_address_pool_name  = local.backend_address_pool_name_web
    default_backend_http_settings_name = local.http_setting_name

    path_rule {
      name                       = "api-path-rule"
      paths                      = ["/api/*"]
      backend_address_pool_name  = local.backend_address_pool_name_api
      backend_http_settings_name = local.http_setting_name
    }
  }

  request_routing_rule {
    name               = local.request_routing_rule_name_web
    rule_type          = "PathBasedRouting"
    http_listener_name = local.listener_name
    url_path_map_name  = local.url_path_map_name
    priority           = 100
  }
}