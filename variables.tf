variable "name" {
  description = "The name of the Azure Cloud Next-Generation Firewall by Palo Alto Networks."
  type        = string
}

variable "resource_group_name" {
  type        = string
  description = "(Required) Specifies the name of the Resource Group in which the NAT Gateway should exist. Changing this forces a new resource to be created."
  nullable    = false
}

variable "location" {
  type        = string
  description = "(Required) Specifies the supported Azure location where the NAT Gateway should exist. Changing this forces a new resource to be created."
  nullable    = false
}

variable "network_type" {
  type        = string
  description = <<-EOF
  Defines how the cloudngfw (Cloud NGFW) is attached.
  - When set to `vnet`, the cloudngfw is used to filter traffic between trusted and untrusted subnets within a Virtual Network.
  - When set to `vwan`, the cloudngfw is used to filter traffic within the Azure Virtual WAN.
  EOF

  validation {
    condition     = contains(["VNET", "VWAN"], var.network_type)
    error_message = "The network type must be either 'VNET' or 'VWAN'"
  }
}

variable "virtual_hub_id" {
  type        = string
  default     = ""
  description = <<-EOF
  The ID of the Azure Virtual HUB to be used for connecting to cloudngfw.
  This variable is required when `attachment_type` is set to "VWAN".
  EOF
}

variable "virtual_network_id" {
  type        = string
  default     = ""
  description = <<-EOF
  The ID of the Azure Virtual Network (VNET) to be used for connecting to cloudngfw.
  This variable is required when `attachment_type` is set to "vnet".
  EOF
}

variable "untrusted_subnet_id" {
  description = <<-EOF
  The ID of the subnet designated for untrusted resources within the virtual network.
  This variable is required when `attachment_type` is set to "vnet".
  EOF
  default     = null
  type        = string
}

variable "trusted_subnet_id" {
  description = <<-EOF
  The ID of the subnet designated for trusted resources within the virtual network.
  This variable is required when `attachment_type` is set to "vnet".
  EOF
  default     = null
  type        = string
}

variable "managed_by" {
  description = "Managed by Azure, Panorama or Strata Cloud Manager (SCM)"
  type        = string

  validation {
    condition     = contains(["AZURE", "PANORAMA", "SCM"], var.managed_by)
    error_message = "The 'managed_by' must be either 'AZURE', 'PANORAMA' or 'SCM'"
  }
}

variable "panorama_registration_string" {
  description = "Panorama registration string"
  type        = string
  default     = ""
}

variable "strata_cloud_manager_name" {
  description = "Strata Cloud Manager name which is intended to manage the policy for this firewall."
  type        = string
  default     = ""
}

variable "user_assigned_managed_identity" {
  type        = string
  default     = null
  description = "Managed identity for the resource."
  nullable    = true
}

variable "public_ip_configuration" {
  type = object({
    allocation_method       = optional(string, "Static")
    ddos_protection_mode    = optional(string, "VirtualNetworkInherited")
    ddos_protection_plan_id = optional(string)
    domain_name_label       = optional(string)
    idle_timeout_in_minutes = optional(number, 30)
    inherit_tags            = optional(bool, false)
    ip_version              = optional(string, "IPv4")
    lock_level              = optional(string, null)
    sku                     = optional(string, "Standard")
    sku_tier                = optional(string, "Regional")
    tags                    = optional(map(string), null)
    zones                   = optional(list(string), ["1", "2", "3"])
  })
  default = {
    allocation_method       = "Static"
    ddos_protection_mode    = "VirtualNetworkInherited"
    idle_timeout_in_minutes = 30
    ip_version              = "IPv4"
    sku_tier                = "Regional"
    sku                     = "Standard"
    zones                   = ["1", "2", "3"]
  }
  description = <<PUBLIC_IP_CONFIGURATION_DETAILS
This object describes the public IP configuration when creating Nat Gateway's with a public IP.  If creating more than one public IP, then these values will be used for all public IPs.

- `allocation_method`       = (Required) - Defines the allocation method for this IP address. Possible values are Static or Dynamic.
- `ddos_protection_mode`    = (Optional) - The DDoS protection mode of the public IP. Possible values are Disabled, Enabled, and VirtualNetworkInherited. Defaults to VirtualNetworkInherited.
- `ddos_protection_plan_id` = (Optional) - The ID of DDoS protection plan associated with the public IP. ddos_protection_plan_id can only be set when ddos_protection_mode is Enabled
- `domain_name_label`       = (Optional) - Label for the Domain Name. Will be used to make up the FQDN. If a domain name label is specified, an A DNS record is created for the public IP in the Microsoft Azure DNS system.
- `idle_timeout_in_minutes` = (Optional) - Specifies the timeout for the TCP idle connection. The value can be set between 4 and 30 minutes.
- `inherit_tags`            = (Optional) - Defaults to false.  Set this to false if only the tags defined on this resource should be applied. - Future functionality leaving in.
- `ip_version`              = (Optional) - The IP Version to use, IPv6 or IPv4. Changing this forces a new resource to be created. Only static IP address allocation is supported for IPv6.
- `lock_level`              = (Optional) - Set this value to override the resource level lock value.  Possible values are `None`, `CanNotDelete`, and `ReadOnly`.
- `sku`                     = (Optional) - The SKU of the Public IP. Accepted values are Basic and Standard. Defaults to Standard to support zones by default. Changing this forces a new resource to be created. When sku_tier is set to Global, sku must be set to Standard.
- `sku_tier`                = (Optional) - The SKU tier of the Public IP. Accepted values are Global and Regional. Defaults to Regional
- `tags`                    = (Optional) - A mapping of tags to assign to the resource.
- `zones`                   = (Optional) - A list of zones where this public IP should be deployed. Defaults to 3 zones. If your region doesn't support zones, then you'll need to set this to null.

  Example Inputs:

```hcl
#Standard Regional IPV4 Public IP address configuration
public_ip_configuration_details = {
  allocation_method       = "Static"
  ddos_protection_mode    = "VirtualNetworkInherited"
  idle_timeout_in_minutes = 30
  ip_version              = "IPv4"
  sku_tier                = "Regional"
  sku                     = "Standard"
}
```
PUBLIC_IP_CONFIGURATION_DETAILS
  nullable    = false
}

variable "public_ips" {
  type = map(object({
    name = string
  }))
  default = {
    ip_1 = {
      name = "pip-01"
    }
  }
  description = <<PUBLIC_IPS
This map will define between 1 and 16 public IP's to be used for the firewall. The `public_ip_configuration` is used to configure common elements across all public IPs."

- `<map key>` - (Required) - The unique arbitrary map key is used by terraform to plan the number of public IP's to create
  - `name` - The name to use for this public IP resource, will be suffixed to the name of the firewall.

Example Input:

```hcl
public_ips = {
  ip_1 = {
    name = "pip-01"
  }
}
```
PUBLIC_IPS
}

variable "nat_public_ips" {
  type = map(object({
    name = string
  }))
  default     = {}
  description = <<PUBLIC_IPS
This map will define between 1 and 16 public IP's to be used for NATing on the firewall. The `public_ip_configuration` is used to configure common elements across all public IPs."

- `<map key>` - (Required) - The unique arbitrary map key is used by terraform to plan the number of public IP's to create
  - `name` - The name to use for this public IP resource, will be suffixed to the name of the firewall.

Example Input:

```hcl
nat_public_ips = {
  ip_1 = {
    name = "nat-pip-1"
  }
}
```
PUBLIC_IPS
}

variable "destination_nats" {
  type = map(object({
    destination_nat_name           = string
    destination_nat_protocol       = string
    frontend_public_ip_address_key = optional(string)
    frontend_port                  = string
    backend_ip_address             = string
    backend_port                   = string
  }))
  default     = {}
  description = <<DESTINATION_NATS
This map will define the destination nats"

- `destination_nat_name` - (`string`, required) the name of the Destination NAT. Must be unique within this map.
- `destination_nat_protocol` - (`string`, required) the protocol for this Destination NAT. Possible values are `TCP` or `UDP`.
- `frontend_public_ip_address_key` - (`string`, optional) the key referencing the public IP that receives the traffic.
- `frontend_port` - (`string`, required) the port on which traffic will be received. Must be in the range from 1 to 65535.
- `backend_ip_address` - (`string`, required) the IPv4 address to which traffic will be forwarded.
- `backend_port` - (`string`, required) the port number to which traffic will be sent. Must be in the range
from 1 to 65535.

```hcl
destination_nats = {
    nat_1 = {
      destination_nat_name          = "test_nat"
      destination_nat_protocol      = "TCP"
      frontend_port                 = "443"
      backend_ip_address            = "10.10.10.10"
      backend_port                  = "8080"
    }
  }
```
DESTINATION_NATS
}

variable "egress_nat_enabled" {
  description = "Enable or disable Egress NAT."
  type        = bool
  default     = false
}

variable "dns_proxy_enabled" {
  description = "Enable or disable DNS proxy."
  type        = bool
  default     = false
}

variable "dns_type" {
  description = "DNS type"
  type        = string
  default     = "AZURE"

  validation {
    condition     = contains(["AZURE", "CUSTOM"], var.dns_type)
    error_message = "The 'dns_type' must be either 'AZURE' or 'CUSTOM'"
  }
}

variable "dns_servers" {
  description = "List of IPs associated with the Firewall"
  type        = list(string)
  default     = []
}

variable "additional_prefix" {
  description = "Additional private ranges, Non-RFC 1918 address."
  type        = list(string)
  default     = []
}

variable "private_source_nat_rules_destination" {
  description = "Array of ipv4 destination address for which source NAT is to be performed."
  type        = list(string)
  default     = []
}

variable "marketplace_details" {
  description = "Marketplace details"
  type = object({
    publisherId = string
    offerId     = string
    planId      = string
  })
  default = {
    publisherId = "paloaltonetworks"
    offerId     = "pan_swfw_cloud_ngfw"
    planId      = "panw-cngfw-payg"
  }
}

variable "plan_data" {
  description = "plan details"
  type = object({
    planId       = string
    billingCycle = string
    usageType    = string
  })
  default = {
    planId       = "panw-cngfw-payg"
    billingCycle = "MONTHLY"
    usageType    = "PAYG"
  }
}

variable "tags" {
  type        = map(string)
  default     = null
  description = "Map of tags to be assigned to this resource"
}

variable "local_rule_stack" {
  type = object({
    description           = optional(string)
    anti_spyware_profile  = optional(string, "BestPractice")
    anti_virus_profile    = optional(string, "BestPractice")
    dns_subscription      = optional(string, "BestPractice")
    file_blocking_profile = optional(string, "BestPractice")
    url_filtering_profile = optional(string, "BestPractice")
    vulnerability_profile = optional(string, "BestPractice")
  })
  default = {
    anti_spyware_profile  = "BestPractice"
    anti_virus_profile    = "BestPractice"
    dns_subscription      = "BestPractice"
    file_blocking_profile = "BestPractice"
    url_filtering_profile = "BestPractice"
    vulnerability_profile = "BestPractice"
  }
}

variable "local_rule_stack_rules" {
  description = "Local rule stack rules"
  type = map(object({
    action_type   = string
    applications  = optional(set(string), ["any"])
    audit_comment = optional(string)
    category = optional(object({
      feeds       = set(string)
      custom_urls = set(string)
    }))
    decryption_rule_type = optional(string, "None")
    description          = optional(string)
    destination = object({
      cidrs                           = optional(set(string))
      countries                       = optional(set(string))
      feeds                           = optional(set(string))
      local_rulestack_fqdn_list_ids   = optional(set(string))
      local_rulestack_prefix_list_ids = optional(set(string))
    })
    enable_logging            = optional(bool, true)
    etag                      = optional(string)
    inspection_certificate_id = optional(string)
    negate_destination        = optional(bool, false)
    negate_source             = optional(bool, false)
    priority                  = number
    protocol                  = optional(string)
    protocol_ports            = optional(set(string))
    enabled                   = optional(bool, true)
    source = object({
      cidrs                           = optional(set(string))
      countries                       = optional(set(string))
      feeds                           = optional(set(string))
      local_rulestack_prefix_list_ids = optional(set(string))
    })
  }))
  default = {}
}

variable "local_rule_stack_prefix_list" {
  type = map(object({
    prefix_list = set(string)
  }))
  default = {}
}

variable "local_rulestack_fqdn_list" {
  type = map(object({
    fully_qualified_domain_names = set(string)
  }))
  default = {}
}

variable "local_rulestack_certificate" {
  type = map(object({
    key_vault_certificate_id = optional(string, null)
    self_signed              = optional(bool, false)
  }))
  default = {}
}
