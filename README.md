<!-- BEGIN_AUTOMATIC_TF_DOCS -->


# Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 4.0.0 |

# Providers

| Name | Version |
|------|---------|
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | >= 4.0.0 |
| <a name="provider_random"></a> [random](#provider\_random) | n/a |

# Examples
## Storage Account Module Usage
main.tf
```hcl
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

module "vpn-gateway" {
  source  = "kumarvna/vpn-gateway/azurerm"
  version = "1.1.0"

  # Resource Group, location, VNet and Subnet details
  resource_group_name  = "rg-shared-westeurope-01"
  virtual_network_name = "vnet-shared-hub-westeurope-001"
  vpn_gateway_name     = "shared-vpn-gw01"

  # client configuration for Point-to-Site VPN Gateway connections
  # this key here for example only. Use your own key pairs for security. 
  vpn_client_configuration = {
    address_space        = "10.1.0.0/24"
    vpn_client_protocols = ["SSTP", "IkeV2"]
    certificate          = <<EOF
MIIDnjCCAoagAwIBAgIhAKB7fd2/hLLoXJHF57TGm7ACkjrWrtgb+KnO+mMsvCw/
MA0GCSqGSIb3DQEBBQUAMGUxCTAHBgNVBAYTADEQMA4GA1UECgwHZXhhbXBsZTEJ
MAcGA1UECwwAMRQwEgYDVQQDDAtleGFtcGxlLmNvbTEPMA0GCSqGSIb3DQEJARYA
MRQwEgYDVQQDDAtleGFtcGxlLmNvbTAeFw0yMDA5MjQyMDAxMDBaFw0yMTA5MjUy
MDAxMDBaME8xCTAHBgNVBAYTADEQMA4GA1UECgwHZXhhbXBsZTEJMAcGA1UECwwA
MRQwEgYDVQQDDAtleGFtcGxlLmNvbTEPMA0GCSqGSIb3DQEJARYAMIIBIjANBgkq
hkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAudme3h7l52ZrCX9uMYtsaJQikuPFCPFw
mZFNCkILDoox03Ag4u+qPcS/Z3pT3QJQrM4Vy/I6K2ZnTWCTUhdh4QD69YPotcvC
/0UBDkaZXO0XHMdqoWJFeqDF0WXvI+Suo2nxmx1lRNc5jZi36VW4SwzDdm31LfWI
7FCDFyBQc3aBgc2SFxWkU0IKsLUnmfXIyWbBYioKcAUj7OuD9MY3TGrKB1xwjHxa
abFQzuPFKTkLMmlXCBWweSS8XJXlnY6gvc1jAz6Vq3KET7V83ZCDVaikKeIstG+y
DFp/Bs+CxMLi0k4nv0fHyXo9dCDkXQlYPgyENi+jo6KLxFdlxa3rmQIDAQABo08w
TTAdBgNVHQ4EFgQUwMSixpf56/TXQNUvGwr/S4dpOlkwHwYDVR0jBBgwFoAUwMSi
xpf56/TXQNUvGwr/S4dpOlkwCwYDVR0RBAQwAoIAMA0GCSqGSIb3DQEBBQUAA4IB
AQCB3UGnJb3k2Sx1m47TQgPnQI3T16XIFsGHMivvwGuxIYz1hZrDhQ/2EepnLicK
oPalygS0ko/1r3xGHcn1Ei/0N4SQTrRMfn4pjvXRGx+Rs2Nl9E3PUAMMcEuqW1Pa
cUQrkEdlGg0t0fBtTpUHqyUFh0xU6Qlk2CIZdo2NaDoI6xpYYJtXqJWtTvOTe5op
MOyajCaVrAXxY4Kk53Yrl1+yhbL+x4JNMrdO4wAn0bR0Teawm1y1WFsu9OHMoZzX
Dgos8H06PH6rPvvvI1IFv3l5flPei3+YaO8m67nINbicW4BkBFwoxqjRnkCjZ+y0
38xRFiD0G8J0rE6wPB/9sAwP
EOF
  }
  # Adding TAG's to your Azure resources (Required)
  tags = {
    ProjectName  = "demo-internal"
    Env          = "dev"
    Owner        = "user@example.com"
    BusinessUnit = "CORP"
    ServiceClass = "Gold"
  }
}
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
```



# Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_bgp_asn_number"></a> [bgp\_asn\_number](#input\_bgp\_asn\_number) | The Autonomous System Number (ASN) to use as part of the BGP | `string` | `"65515"` | no |
| <a name="input_bgp_peer_weight"></a> [bgp\_peer\_weight](#input\_bgp\_peer\_weight) | The weight added to routes which have been learned through BGP peering. Valid values can be between 0 and 100 | `string` | `""` | no |
| <a name="input_bgp_peering_addresses"></a> [bgp\_peering\_addresses](#input\_bgp\_peering\_addresses) | Zero, one or two peering-address entries. Provide at most one entry unless active\_active=true, then up to two.<br/>When the VNG has multiple ip\_configuration blocks, ip\_configuration\_name is required. | <pre>list(object({<br/>    # REQUIRED when the gateway has multiple ip_configuration blocks.<br/>    # Optional when there is only one ip_configuration.<br/>    ip_configuration_name = optional(string)<br/>    # APIPA must be in 169.254.21.0–169.254.22.255<br/>    apipa_addresses = list(string)<br/>  }))</pre> | `[]` | no |
| <a name="input_enable_active_active"></a> [enable\_active\_active](#input\_enable\_active\_active) | If true, an active-active Virtual Network Gateway will be created. An active-active gateway requires a HighPerformance or an UltraPerformance sku. If false, an active-standby gateway will be created. Defaults to false. | `bool` | `false` | no |
| <a name="input_enable_bgp"></a> [enable\_bgp](#input\_enable\_bgp) | If true, BGP (Border Gateway Protocol) will be enabled for this Virtual Network Gateway. Defaults to false | `bool` | `false` | no |
| <a name="input_env_code"></a> [env\_code](#input\_env\_code) | n/a | `string` | n/a | yes |
| <a name="input_express_route_circuit_id"></a> [express\_route\_circuit\_id](#input\_express\_route\_circuit\_id) | The ID of the Express Route Circuit when creating an ExpressRoute connection | `any` | `null` | no |
| <a name="input_expressroute_sku"></a> [expressroute\_sku](#input\_expressroute\_sku) | Configuration of the size and capacity of the virtual network gateway for ExpressRoute type. Valid options are Standard, HighPerformance, UltraPerformance, ErGw1AZ, ErGw2AZ, ErGw3AZ and depend on the type, vpn\_type and generation arguments | `string` | `"Standard"` | no |
| <a name="input_gateway_connection_protocol"></a> [gateway\_connection\_protocol](#input\_gateway\_connection\_protocol) | The IKE protocol version to use. Possible values are IKEv1 and IKEv2. Defaults to IKEv2 | `string` | `"IKEv2"` | no |
| <a name="input_gateway_connection_type"></a> [gateway\_connection\_type](#input\_gateway\_connection\_type) | The type of connection. Valid options are IPsec (Site-to-Site), ExpressRoute (ExpressRoute), and Vnet2Vnet (VNet-to-VNet) | `string` | `"IPsec"` | no |
| <a name="input_gateway_type"></a> [gateway\_type](#input\_gateway\_type) | The type of the Virtual Network Gateway. Valid options are Vpn or ExpressRoute | `string` | `"Vpn"` | no |
| <a name="input_local_bgp_settings"></a> [local\_bgp\_settings](#input\_local\_bgp\_settings) | Local Network Gateway's BGP speaker settings | `list(object({ asn_number = number, peering_address = string, peer_weight = number }))` | `null` | no |
| <a name="input_local_networks"></a> [local\_networks](#input\_local\_networks) | Local network gateway definitions and optional traffic selectors per connection. | <pre>list(object({<br/>    local_gw_name         = string<br/>    local_gateway_address = string<br/>    local_address_space   = list(string)<br/>    shared_key            = string<br/>  }))</pre> | `[]` | no |
| <a name="input_local_networks_ipsec_policy"></a> [local\_networks\_ipsec\_policy](#input\_local\_networks\_ipsec\_policy) | IPSec policy for local networks. Only a single policy can be defined for a connection.<br/>Includes optional traffic selector CIDRs for encryption domains. | <pre>object({<br/>    dh_group         = string<br/>    ike_encryption   = string<br/>    ike_integrity    = string<br/>    ipsec_encryption = string<br/>    ipsec_integrity  = string<br/>    pfs_group        = string<br/>    sa_datasize      = number<br/>    sa_lifetime      = number<br/>    # Optional traffic selector CIDRs<br/>    traffic_selector_local_cidrs  = optional(list(string))<br/>    traffic_selector_remote_cidrs = optional(list(string))<br/>  })</pre> | `null` | no |
| <a name="input_location"></a> [location](#input\_location) | The location/region to keep all your network resources. To get the list of all locations with table format from azure cli, run 'az account list-locations -o table' | `string` | `""` | no |
| <a name="input_peer_virtual_network_gateway_id"></a> [peer\_virtual\_network\_gateway\_id](#input\_peer\_virtual\_network\_gateway\_id) | The ID of the peer virtual network gateway when creating a VNet-to-VNet connection | `any` | `null` | no |
| <a name="input_public_ip_allocation_method"></a> [public\_ip\_allocation\_method](#input\_public\_ip\_allocation\_method) | Defines the allocation method for this IP address. Possible values are Static or Dynamic. Defaults to Dynamic | `string` | `"Dynamic"` | no |
| <a name="input_public_ip_sku"></a> [public\_ip\_sku](#input\_public\_ip\_sku) | The SKU of the Public IP. Accepted values are Basic and Standard. Defaults to Basic | `string` | `"Standard"` | no |
| <a name="input_public_ip_zone"></a> [public\_ip\_zone](#input\_public\_ip\_zone) | A list of availability zones for the Public IP. Possible values are 1, 2, and 3. This is only applicable for Standard SKU | `list(string)` | `[]` | no |
| <a name="input_region_code"></a> [region\_code](#input\_region\_code) | n/a | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | A container that holds related resources for an Azure solution | `string` | `""` | no |
| <a name="input_subnet_name"></a> [subnet\_name](#input\_subnet\_name) | The name of the subnet to use in VM scale set | `string` | `""` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | A map of tags to add to all resources | `map(string)` | `{}` | no |
| <a name="input_virtual_network_name"></a> [virtual\_network\_name](#input\_virtual\_network\_name) | The name of the virtual network | `string` | `""` | no |
| <a name="input_vpn_client_configuration"></a> [vpn\_client\_configuration](#input\_vpn\_client\_configuration) | Virtual Network Gateway client configuration to accept IPSec point-to-site connections | `object({ address_space = string, certificate = string, vpn_client_protocols = list(string) })` | `null` | no |
| <a name="input_vpn_gateway_name"></a> [vpn\_gateway\_name](#input\_vpn\_gateway\_name) | The name of the Virtual Network Gateway | `string` | `""` | no |
| <a name="input_vpn_gw_generation"></a> [vpn\_gw\_generation](#input\_vpn\_gw\_generation) | The Generation of the Virtual Network gateway. Possible values include Generation1, Generation2 or None | `string` | `"Generation1"` | no |
| <a name="input_vpn_gw_sku"></a> [vpn\_gw\_sku](#input\_vpn\_gw\_sku) | Configuration of the size and capacity of the virtual network gateway. Valid options are Basic, VpnGw1, VpnGw2, VpnGw3, VpnGw4,VpnGw5, VpnGw1AZ, VpnGw2AZ, VpnGw3AZ,VpnGw4AZ and VpnGw5AZ and depend on the type, vpn\_type and generation arguments | `string` | `"VpnGw1"` | no |
| <a name="input_vpn_type"></a> [vpn\_type](#input\_vpn\_type) | The routing type of the Virtual Network Gateway. Valid options are RouteBased or PolicyBased. Defaults to RouteBased | `string` | `"RouteBased"` | no |

# Outputs

| Name | Description |
|------|-------------|
| <a name="output_vpn_gateway_id"></a> [vpn\_gateway\_id](#output\_vpn\_gateway\_id) | The resource ID of the virtual network gateway |
| <a name="output_vpn_gateway_public_ip"></a> [vpn\_gateway\_public\_ip](#output\_vpn\_gateway\_public\_ip) | The public IP of the virtual network gateway |
| <a name="output_vpn_gateway_public_ip_fqdn"></a> [vpn\_gateway\_public\_ip\_fqdn](#output\_vpn\_gateway\_public\_ip\_fqdn) | Fully qualified domain name of the virtual network gateway |

# Resources

| Name | Type |
|------|------|
| [azurerm_local_network_gateway.localgw](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/local_network_gateway) | resource |
| [azurerm_public_ip.pip_aa](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_public_ip.pip_gw](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_virtual_network_gateway.vpngw](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway) | resource |
| [azurerm_virtual_network_gateway_connection.az-hub-onprem](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/virtual_network_gateway_connection) | resource |
| [random_string.str](https://registry.terraform.io/providers/hashicorp/random/latest/docs/resources/string) | resource |
| [azurerm_resource_group.rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) | data source |
| [azurerm_subnet.snet](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/subnet) | data source |
| [azurerm_virtual_network.vnet](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/virtual_network) | data source |
<!-- END_AUTOMATIC_TF_DOCS -->
