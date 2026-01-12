module "vpn-gateway" {
  source = "git@github.com:HAVI-SC-CE/terraform-azurerm-vpn-gateway"

  # Iterate over the local map of gateways
  for_each = local.vgw

  # Context-level inputs (same for all, or you can make these per-gateway if needed)
  resource_group_name  = each.value.this.name
  location             = each.value.this.location
  virtual_network_name = each.value.virtual_network_name

  # Use the map key as the gateway name
  vpn_gateway_name = each.key

  # Pass per-gateway settings from the map value
  env_code                    = each.value.env_code
  region_code                 = each.value.region_code
  gateway_type                = each.value.gateway_type
  vpn_type                    = each.value.vpn_type
  vpn_gw_sku                  = each.value.vpn_gw_sku
  gateway_connection_type     = each.value.gateway_connection_type
  enable_bgp                  = each.value.enable_bgp
  enable_active_active        = each.value.enable_active_active
  public_ip_sku               = each.value.public_ip_sku
  public_ip_allocation_method = each.value.public_ip_allocation_method
  vpn_gw_generation           = each.value.vpn_gw_generation

  # Local network gateway connections (list of objects)
  local_networks = each.value.local_networks

  gateway_connection_protocol = each.value.gateway_connection_protocol
  local_networks_ipsec_policy = each.value.local_networks_ipsec_policy

  # Tags: keep as a var, or make it per-gateway via each.value.tags
  tags = {}

  depends_on = [
    azurerm_resource_group.this,
    azurerm_virtual_network.this,
    azurerm_subnet.gateway
  ]
}
