## Contribution
- Clone the repository into VS Code
- Switch to the **development** branch
- Install Python and pip (if not already installed)
    - Download Python from **[Python download page](https://www.python.org/downloads/)**
    Note: During installation, make sure to check the option to add Python to your PATH.
- Install pre-commit (if not already installed)
    - Open Command Prompt
        - enter: ```pip install pre-commit```
- Enable pre-commit for the repository
    - Open Command Prompt
        - Change directory to that of the repository
        - enter: ```pre-commit install```
- Make the required changes
- Commit your changes with your commit messages in the following format:
    - BREAKING CHANGE: *commit message*
    - feat: *commit message*
    - fix: *commit message*
- Create a merge request to bring those changes back into the **main** branch.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >=1.9 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | >= 2.0.1, < 3.0.0 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 3.116, < 5.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azapi"></a> [azapi](#provider\_azapi) | 2.4.0 |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | 4.31.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azapi_resource.palo_alto_cloud_ngfw](https://registry.terraform.io/providers/azure/azapi/latest/docs/resources/resource) | resource |
| [azapi_resource.vwan](https://registry.terraform.io/providers/azure/azapi/latest/docs/resources/resource) | resource |
| [azurerm_marketplace_agreement.pacngfw](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/marketplace_agreement) | resource |
| [azurerm_palo_alto_local_rulestack.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/palo_alto_local_rulestack) | resource |
| [azurerm_palo_alto_local_rulestack_certificate.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/palo_alto_local_rulestack_certificate) | resource |
| [azurerm_palo_alto_local_rulestack_fqdn_list.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/palo_alto_local_rulestack_fqdn_list) | resource |
| [azurerm_palo_alto_local_rulestack_prefix_list.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/palo_alto_local_rulestack_prefix_list) | resource |
| [azurerm_palo_alto_local_rulestack_rule.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/palo_alto_local_rulestack_rule) | resource |
| [azurerm_public_ip.nat](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_public_ip.this](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_subscription.current](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/subscription) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_additional_prefix"></a> [additional\_prefix](#input\_additional\_prefix) | Additional private ranges, Non-RFC 1918 address. | `list(string)` | `[]` | no |
| <a name="input_destination_nats"></a> [destination\_nats](#input\_destination\_nats) | This map will define the destination nats"<br/><br/>- `destination_nat_name` - (`string`, required) the name of the Destination NAT. Must be unique within this map.<br/>- `destination_nat_protocol` - (`string`, required) the protocol for this Destination NAT. Possible values are `TCP` or `UDP`.<br/>- `frontend_public_ip_address_key` - (`string`, optional) the key referencing the public IP that receives the traffic.<br/>- `frontend_port` - (`string`, required) the port on which traffic will be received. Must be in the range from 1 to 65535.<br/>- `backend_ip_address` - (`string`, required) the IPv4 address to which traffic will be forwarded.<br/>- `backend_port` - (`string`, required) the port number to which traffic will be sent. Must be in the range<br/>from 1 to 65535.<pre>hcl<br/>destination_nats = {<br/>    nat_1 = {<br/>      destination_nat_name          = "test_nat"<br/>      destination_nat_protocol      = "TCP"<br/>      frontend_port                 = "443"<br/>      backend_ip_address            = "10.10.10.10"<br/>      backend_port                  = "8080"<br/>    }<br/>  }</pre> | <pre>map(object({<br/>    destination_nat_name           = string<br/>    destination_nat_protocol       = string<br/>    frontend_public_ip_address_key = optional(string)<br/>    frontend_port                  = string<br/>    backend_ip_address             = string<br/>    backend_port                   = string<br/>  }))</pre> | `{}` | no |
| <a name="input_dns_proxy_enabled"></a> [dns\_proxy\_enabled](#input\_dns\_proxy\_enabled) | Enable or disable DNS proxy. | `bool` | `false` | no |
| <a name="input_dns_servers"></a> [dns\_servers](#input\_dns\_servers) | List of IPs associated with the Firewall | `list(string)` | `[]` | no |
| <a name="input_dns_type"></a> [dns\_type](#input\_dns\_type) | DNS type | `string` | `"AZURE"` | no |
| <a name="input_egress_nat_enabled"></a> [egress\_nat\_enabled](#input\_egress\_nat\_enabled) | Enable or disable Egress NAT. | `bool` | `false` | no |
| <a name="input_local_rule_stack"></a> [local\_rule\_stack](#input\_local\_rule\_stack) | n/a | <pre>object({<br/>    description           = optional(string)<br/>    anti_spyware_profile  = optional(string, "BestPractice")<br/>    anti_virus_profile    = optional(string, "BestPractice")<br/>    dns_subscription      = optional(string, "BestPractice")<br/>    file_blocking_profile = optional(string, "BestPractice")<br/>    url_filtering_profile = optional(string, "BestPractice")<br/>    vulnerability_profile = optional(string, "BestPractice")<br/>  })</pre> | <pre>{<br/>  "anti_spyware_profile": "BestPractice",<br/>  "anti_virus_profile": "BestPractice",<br/>  "dns_subscription": "BestPractice",<br/>  "file_blocking_profile": "BestPractice",<br/>  "url_filtering_profile": "BestPractice",<br/>  "vulnerability_profile": "BestPractice"<br/>}</pre> | no |
| <a name="input_local_rule_stack_prefix_list"></a> [local\_rule\_stack\_prefix\_list](#input\_local\_rule\_stack\_prefix\_list) | n/a | <pre>map(object({<br/>    prefix_list = set(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_local_rule_stack_rules"></a> [local\_rule\_stack\_rules](#input\_local\_rule\_stack\_rules) | Local rule stack rules | <pre>map(object({<br/>    action_type   = string<br/>    applications  = optional(set(string), ["any"])<br/>    audit_comment = optional(string)<br/>    category = optional(object({<br/>      feeds       = set(string)<br/>      custom_urls = set(string)<br/>    }))<br/>    decryption_rule_type = optional(string, "None")<br/>    description          = optional(string)<br/>    destination = object({<br/>      cidrs                           = optional(set(string))<br/>      countries                       = optional(set(string))<br/>      feeds                           = optional(set(string))<br/>      local_rulestack_fqdn_list_ids   = optional(set(string))<br/>      local_rulestack_prefix_list_ids = optional(set(string))<br/>    })<br/>    enable_logging            = optional(bool, true)<br/>    etag                      = optional(string)<br/>    inspection_certificate_id = optional(string)<br/>    negate_destination        = optional(bool, false)<br/>    negate_source             = optional(bool, false)<br/>    priority                  = number<br/>    protocol                  = optional(string)<br/>    protocol_ports            = optional(set(string))<br/>    enabled                   = optional(bool, true)<br/>    source = object({<br/>      cidrs                           = optional(set(string))<br/>      countries                       = optional(set(string))<br/>      feeds                           = optional(set(string))<br/>      local_rulestack_prefix_list_ids = optional(set(string))<br/>    })<br/>  }))</pre> | `{}` | no |
| <a name="input_local_rulestack_certificate"></a> [local\_rulestack\_certificate](#input\_local\_rulestack\_certificate) | n/a | <pre>map(object({<br/>    key_vault_certificate_id = optional(string, null)<br/>    self_signed              = optional(bool, false)<br/>  }))</pre> | `{}` | no |
| <a name="input_local_rulestack_fqdn_list"></a> [local\_rulestack\_fqdn\_list](#input\_local\_rulestack\_fqdn\_list) | n/a | <pre>map(object({<br/>    fully_qualified_domain_names = set(string)<br/>  }))</pre> | `{}` | no |
| <a name="input_location"></a> [location](#input\_location) | (Required) Specifies the supported Azure location where the NAT Gateway should exist. Changing this forces a new resource to be created. | `string` | n/a | yes |
| <a name="input_managed_by"></a> [managed\_by](#input\_managed\_by) | Managed by Azure, Panorama or Strata Cloud Manager (SCM) | `string` | n/a | yes |
| <a name="input_marketplace_details"></a> [marketplace\_details](#input\_marketplace\_details) | Marketplace details | <pre>object({<br/>    publisherId = string<br/>    offerId     = string<br/>    planId      = string<br/>  })</pre> | <pre>{<br/>  "offerId": "pan_swfw_cloud_ngfw",<br/>  "planId": "panw-cngfw-payg",<br/>  "publisherId": "paloaltonetworks"<br/>}</pre> | no |
| <a name="input_name"></a> [name](#input\_name) | The name of the Azure Cloud Next-Generation Firewall by Palo Alto Networks. | `string` | n/a | yes |
| <a name="input_nat_public_ips"></a> [nat\_public\_ips](#input\_nat\_public\_ips) | This map will define between 1 and 16 public IP's to be used for NATing on the firewall. The `public_ip_configuration` is used to configure common elements across all public IPs."<br/><br/>- `<map key>` - (Required) - The unique arbitrary map key is used by terraform to plan the number of public IP's to create<br/>  - `name` - The name to use for this public IP resource, will be suffixed to the name of the firewall.<br/><br/>Example Input:<pre>hcl<br/>nat_public_ips = {<br/>  ip_1 = {<br/>    name = "nat-pip-1"<br/>  }<br/>}</pre> | <pre>map(object({<br/>    name = string<br/>  }))</pre> | `{}` | no |
| <a name="input_network_type"></a> [network\_type](#input\_network\_type) | Defines how the cloudngfw (Cloud NGFW) is attached.<br/>- When set to `vnet`, the cloudngfw is used to filter traffic between trusted and untrusted subnets within a Virtual Network.<br/>- When set to `vwan`, the cloudngfw is used to filter traffic within the Azure Virtual WAN. | `string` | n/a | yes |
| <a name="input_panorama_registration_string"></a> [panorama\_registration\_string](#input\_panorama\_registration\_string) | Panorama registration string | `string` | `""` | no |
| <a name="input_plan_data"></a> [plan\_data](#input\_plan\_data) | plan details | <pre>object({<br/>    planId       = string<br/>    billingCycle = string<br/>    usageType    = string<br/>  })</pre> | <pre>{<br/>  "billingCycle": "MONTHLY",<br/>  "planId": "panw-cngfw-payg",<br/>  "usageType": "PAYG"<br/>}</pre> | no |
| <a name="input_private_source_nat_rules_destination"></a> [private\_source\_nat\_rules\_destination](#input\_private\_source\_nat\_rules\_destination) | Array of ipv4 destination address for which source NAT is to be performed. | `list(string)` | `[]` | no |
| <a name="input_public_ip_configuration"></a> [public\_ip\_configuration](#input\_public\_ip\_configuration) | This object describes the public IP configuration when creating Nat Gateway's with a public IP.  If creating more than one public IP, then these values will be used for all public IPs.<br/><br/>- `allocation_method`       = (Required) - Defines the allocation method for this IP address. Possible values are Static or Dynamic.<br/>- `ddos_protection_mode`    = (Optional) - The DDoS protection mode of the public IP. Possible values are Disabled, Enabled, and VirtualNetworkInherited. Defaults to VirtualNetworkInherited.<br/>- `ddos_protection_plan_id` = (Optional) - The ID of DDoS protection plan associated with the public IP. ddos\_protection\_plan\_id can only be set when ddos\_protection\_mode is Enabled<br/>- `domain_name_label`       = (Optional) - Label for the Domain Name. Will be used to make up the FQDN. If a domain name label is specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system.<br/>- `idle_timeout_in_minutes` = (Optional) - Specifies the timeout for the TCP idle connection. The value can be set between 4 and 30 minutes.<br/>- `inherit_tags`            = (Optional) - Defaults to false.  Set this to false if only the tags defined on this resource should be applied. - Future functionality leaving in.<br/>- `ip_version`              = (Optional) - The IP Version to use, IPv6 or IPv4. Changing this forces a new resource to be created. Only static IP address allocation is supported for IPv6.<br/>- `lock_level`              = (Optional) - Set this value to override the resource level lock value.  Possible values are `None`, `CanNotDelete`, and `ReadOnly`.<br/>- `sku`                     = (Optional) - The SKU of the Public IP. Accepted values are Basic and Standard. Defaults to Standard to support zones by default. Changing this forces a new resource to be created. When sku\_tier is set to Global, sku must be set to Standard.<br/>- `sku_tier`                = (Optional) - The SKU tier of the Public IP. Accepted values are Global and Regional. Defaults to Regional<br/>- `tags`                    = (Optional) - A mapping of tags to assign to the resource.<br/>- `zones`                   = (Optional) - A list of zones where this public IP should be deployed. Defaults to 3 zones. If your region doesn't support zones, then you'll need to set this to null.<br/><br/>  Example Inputs:<pre>hcl<br/>#Standard Regional IPV4 Public IP address configuration<br/>public_ip_configuration_details = {<br/>  allocation_method       = "Static"<br/>  ddos_protection_mode    = "VirtualNetworkInherited"<br/>  idle_timeout_in_minutes = 30<br/>  ip_version              = "IPv4"<br/>  sku_tier                = "Regional"<br/>  sku                     = "Standard"<br/>}</pre> | <pre>object({<br/>    allocation_method       = optional(string, "Static")<br/>    ddos_protection_mode    = optional(string, "VirtualNetworkInherited")<br/>    ddos_protection_plan_id = optional(string)<br/>    domain_name_label       = optional(string)<br/>    idle_timeout_in_minutes = optional(number, 30)<br/>    inherit_tags            = optional(bool, false)<br/>    ip_version              = optional(string, "IPv4")<br/>    lock_level              = optional(string, null)<br/>    sku                     = optional(string, "Standard")<br/>    sku_tier                = optional(string, "Regional")<br/>    tags                    = optional(map(string), null)<br/>    zones                   = optional(list(string), ["1", "2", "3"])<br/>  })</pre> | <pre>{<br/>  "allocation_method": "Static",<br/>  "ddos_protection_mode": "VirtualNetworkInherited",<br/>  "idle_timeout_in_minutes": 30,<br/>  "ip_version": "IPv4",<br/>  "sku": "Standard",<br/>  "sku_tier": "Regional",<br/>  "zones": [<br/>    "1",<br/>    "2",<br/>    "3"<br/>  ]<br/>}</pre> | no |
| <a name="input_public_ips"></a> [public\_ips](#input\_public\_ips) | This map will define between 1 and 16 public IP's to be used for the firewall. The `public_ip_configuration` is used to configure common elements across all public IPs."<br/><br/>- `<map key>` - (Required) - The unique arbitrary map key is used by terraform to plan the number of public IP's to create<br/>  - `name` - The name to use for this public IP resource, will be suffixed to the name of the firewall.<br/><br/>Example Input:<pre>hcl<br/>public_ips = {<br/>  ip_1 = {<br/>    name = "pip-01"<br/>  }<br/>}</pre> | <pre>map(object({<br/>    name = string<br/>  }))</pre> | <pre>{<br/>  "ip_1": {<br/>    "name": "pip-01"<br/>  }<br/>}</pre> | no |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | (Required) Specifies the name of the Resource Group in which the NAT Gateway should exist. Changing this forces a new resource to be created. | `string` | n/a | yes |
| <a name="input_strata_cloud_manager_name"></a> [strata\_cloud\_manager\_name](#input\_strata\_cloud\_manager\_name) | Strata Cloud Manager name which is intended to manage the policy for this firewall. | `string` | `""` | no |
| <a name="input_tags"></a> [tags](#input\_tags) | Map of tags to be assigned to this resource | `map(string)` | `null` | no |
| <a name="input_trusted_subnet_id"></a> [trusted\_subnet\_id](#input\_trusted\_subnet\_id) | The ID of the subnet designated for trusted resources within the virtual network.<br/>This variable is required when `attachment_type` is set to "vnet". | `string` | `null` | no |
| <a name="input_untrusted_subnet_id"></a> [untrusted\_subnet\_id](#input\_untrusted\_subnet\_id) | The ID of the subnet designated for untrusted resources within the virtual network.<br/>This variable is required when `attachment_type` is set to "vnet". | `string` | `null` | no |
| <a name="input_user_assigned_managed_identity"></a> [user\_assigned\_managed\_identity](#input\_user\_assigned\_managed\_identity) | Managed identity for the resource. | `string` | `null` | no |
| <a name="input_virtual_hub_id"></a> [virtual\_hub\_id](#input\_virtual\_hub\_id) | The ID of the Azure Virtual HUB to be used for connecting to cloudngfw.<br/>This variable is required when `attachment_type` is set to "VWAN". | `string` | `""` | no |
| <a name="input_virtual_network_id"></a> [virtual\_network\_id](#input\_virtual\_network\_id) | The ID of the Azure Virtual Network (VNET) to be used for connecting to cloudngfw.<br/>This variable is required when `attachment_type` is set to "vnet". | `string` | `""` | no |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
