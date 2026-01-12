module "vpn-gateway" {
  source = "git@github.com:HAVI-SC-CE/terraform-azurerm-vpn-gateway"

  # Iterate over the local map of gateways
  for_each = local.vgw

  # Context-level inputs (same for all, or you can make these per-gateway if needed)
  resource_group_name  = azurerm_resource_group.this.name
  virtual_network_name = azurerm_virtual_network.this.name

  # Use the map key as the gateway name
  vpn_gateway_name = each.key

  # Pass per-gateway settings from the map value
  gateway_type             = each.value.gateway_type
  vpn_type                 = each.value.vpn_type
  vpn_gw_sku               = each.value.vpn_gw_sku
  gateway_connection_type  = each.value.gateway_connection_type
  express_route_circuit_id = each.value.express_route_circuit_id

  enable_bgp                  = each.value.enable_bgp
  enable_active_active        = each.value.enable_active_active
  public_ip_sku               = each.value.public_ip_sku
  public_ip_allocation_method = each.value.public_ip_allocation_method
  vpn_gw_generation           = each.value.vpn_gw_generation

  # Tags: keep as a var, or make it per-gateway via each.value.tags
  tags = {}
}

