locals {

  vgw = {
    vgw-poc-vpn1 = {
      resource_group_name         = azurerm_resource_group.this.name     # Using tofu remote state to use a existing RG or create new one
      location                    = azurerm_resource_group.this.location # Using remote state to reference the existing resource group’s location (or hardcode, e.g., "westeurope")
      virtual_network_name        = azurerm_virtual_network.this.name    # Using remote state to reference the existing VNet name to use the GatewaySubnet
      env_code                    = "sbx"
      region_code                 = "we"
      gateway_type                = "Vpn"
      vpn_type                    = "RouteBased"
      vpn_gw_sku                  = "VpnGw2"
      gateway_connection_type     = "IPsec"
      enable_bgp                  = false
      enable_active_active        = false
      public_ip_sku               = "Standard"
      public_ip_allocation_method = "Static"
      vpn_gw_generation           = "Generation2"
      local_networks = [
        {
          local_gw_name         = "onpremise"
          local_gateway_address = "8.8.8.8"
          local_address_space = [
            "192.168.254.0/24"
          ]
          shared_key = ""
        },
      ]
      gateway_connection_protocol = "IKEv2"
      local_networks_ipsec_policy = {
        dh_group         = "DHGroup14"
        ike_encryption   = "AES256"
        ike_integrity    = "SHA256"
        ipsec_encryption = "AES256"
        ipsec_integrity  = "SHA256"
        pfs_group        = "PFS14"
        sa_datasize      = 102400000
        sa_lifetime      = 28800
        #traffic selectors
        # Client side
        traffic_selector_local_cidrs = ["192.168.254.0/24"]
        # Havi side
        traffic_selector_remote_cidrs = [
          "100.64.0.0/24",
          "100.64.1.0/24"
        ]
      }
    }
  }
}