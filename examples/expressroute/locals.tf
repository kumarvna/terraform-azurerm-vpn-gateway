locals {
  vgw = {
    vgw-poc-exp01 = {
      env_code                    = "sbx"
      region_code                 = "we"
      gateway_type                = "ExpressRoute"
      vpn_type                    = "RouteBased"
      expressroute_sku            = "Standard"
      gateway_connection_type     = "ExpressRoute"
      express_route_circuit_id    = "exp-route-circuit-id-placeholder"
      enable_bgp                  = false
      enable_active_active        = false
      public_ip_sku               = "Standard"
      public_ip_allocation_method = "Dynamic"
      vpn_gw_generation           = "None"
      local_networks              = []
    }
  }
}