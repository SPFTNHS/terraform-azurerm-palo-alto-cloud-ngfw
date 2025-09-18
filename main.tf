data "azurerm_subscription" "current" {}

resource "azurerm_marketplace_agreement" "pacngfw" {
  publisher = var.marketplace_details.publisherId
  offer     = var.marketplace_details.offerId
  plan      = var.marketplace_details.planId
}

# Public IP addresses
resource "azurerm_public_ip" "this" {
  for_each = var.public_ips

  name                    = "${var.name}-${each.value.name}"
  allocation_method       = var.public_ip_configuration.allocation_method
  location                = var.location
  resource_group_name     = var.resource_group_name
  ddos_protection_mode    = var.public_ip_configuration.ddos_protection_mode
  ddos_protection_plan_id = var.public_ip_configuration.ddos_protection_plan_id
  domain_name_label       = var.public_ip_configuration.domain_name_label
  idle_timeout_in_minutes = var.public_ip_configuration.idle_timeout_in_minutes
  ip_version              = var.public_ip_configuration.ip_version
  sku                     = var.public_ip_configuration.sku
  sku_tier                = var.public_ip_configuration.sku_tier
  tags                    = var.public_ip_configuration.tags != null && var.public_ip_configuration != {} ? var.public_ip_configuration.tags : var.tags
  zones                   = var.public_ip_configuration.zones
}

# NAT public IP addresses
resource "azurerm_public_ip" "nat" {
  for_each = var.nat_public_ips

  name                    = "${var.name}-${each.value.name}"
  allocation_method       = var.public_ip_configuration.allocation_method
  location                = var.location
  resource_group_name     = var.resource_group_name
  ddos_protection_mode    = var.public_ip_configuration.ddos_protection_mode
  ddos_protection_plan_id = var.public_ip_configuration.ddos_protection_plan_id
  domain_name_label       = var.public_ip_configuration.domain_name_label
  idle_timeout_in_minutes = var.public_ip_configuration.idle_timeout_in_minutes
  ip_version              = var.public_ip_configuration.ip_version
  sku                     = var.public_ip_configuration.sku
  sku_tier                = var.public_ip_configuration.sku_tier
  tags                    = var.public_ip_configuration.tags != null && var.public_ip_configuration != {} ? var.public_ip_configuration.tags : var.tags
  zones                   = var.public_ip_configuration.zones
}

# Rule Stack
resource "azurerm_palo_alto_local_rulestack" "this" {
  count               = var.managed_by == "AZURE" ? 1 : 0
  name                = "${var.name}-lrs"
  resource_group_name = var.resource_group_name
  location            = var.location
  description         = try(var.local_rule_stack.description, null)

  anti_spyware_profile  = var.local_rule_stack.anti_spyware_profile
  anti_virus_profile    = var.local_rule_stack.anti_virus_profile
  dns_subscription      = var.local_rule_stack.dns_subscription
  file_blocking_profile = var.local_rule_stack.file_blocking_profile
  url_filtering_profile = var.local_rule_stack.url_filtering_profile
  vulnerability_profile = var.local_rule_stack.vulnerability_profile
}

# VWAN Appliance
resource "azapi_resource" "vwan" {
  count                     = var.network_type == "VWAN" ? 1 : 0
  type                      = "Microsoft.Network/networkVirtualAppliances@2024-07-01"
  schema_validation_enabled = false

  name      = var.name
  parent_id = local.resource_group_id
  location  = var.location
  body = {
    properties = {
      delegation = {
        serviceName = "PaloAltoNetworks.Cloudngfw/firewalls"
      }
      virtualHub = {
        id = var.virtual_hub_id
      }
    }
  }
}

# Cloud NGFW
resource "azapi_resource" "palo_alto_cloud_ngfw" {
  type                      = "PaloAltoNetworks.Cloudngfw/firewalls@2025-05-23"
  schema_validation_enabled = false
  name                      = var.name
  parent_id                 = local.resource_group_id
  location                  = var.location

  body = {
    properties = {
      marketplaceDetails = {
        publisherId = var.marketplace_details.publisherId
        offerId     = var.marketplace_details.offerId
      }
      associatedRulestack = var.managed_by == "AZURE" ? {
        resourceId = azurerm_palo_alto_local_rulestack.this[0].id
      } : null
      isPanoramaManaged = var.managed_by == "PANORAMA" ? "TRUE" : "FALSE"
      panoramaConfig = var.managed_by == "PANORAMA" ? {
        configString = base64encode(var.panorama_registration_string)
      } : null
      isStrataCloudManaged = var.managed_by == "SCM" ? "TRUE" : "FALSE"
      strataCloudManagerConfig = var.managed_by == "SCM" ? {
        cloudManagerName = var.strata_cloud_manager_name
      } : null
      frontEndSettings = [
        for nat in var.destination_nats :
        {
          backendConfiguration = {
            address = {
              address = nat.backend_ip_address
            }
            port = nat.backend_port
          }
          frontendConfiguration = {
            address = {
              resourceId = coalesce(
                try(azurerm_public_ip.this[nat.frontend_public_ip_address_key].id, null),
                try(azurerm_public_ip.this[keys(var.public_ips)[0]].id, null)
              )
            }
            port = nat.frontend_port
          }
          name     = nat.destination_nat_name
          protocol = nat.destination_nat_protocol
        }
      ]
      networkProfile = {
        networkType                      = var.network_type
        privateSourceNatRulesDestination = var.private_source_nat_rules_destination
        publicIps = [
          for ip in azurerm_public_ip.this : {
            resourceId = ip.id
          }
        ]
        enableEgressNat = "ENABLED"
        egressNatIp = var.nat_public_ips != null ? [
          for ip in azurerm_public_ip.nat : {
            resourceId = ip.id
          }
          ] : [
          for ip in azurerm_public_ip.this : {
            resourceId = ip.id
          }
        ]
        vnetConfiguration = var.network_type == "VNET" ? {
          vnet = {
            resourceId = var.virtual_network_id
          }
          trustSubnet = {
            resourceId = var.trusted_subnet_id
          }
          unTrustSubnet = {
            resourceId = var.untrusted_subnet_id
          }
        } : null
        vwanConfiguration = var.network_type == "VWAN" ? {
          networkVirtualApplianceId = azapi_resource.vwan[0].id
          vHub = {
            resourceId = var.virtual_hub_id
          }
        } : null
        trustedRanges = var.additional_prefix
      }
      dnsSettings = {
        enableDnsProxy = var.dns_proxy_enabled ? "ENABLED" : "DISABLED"
        enabledDnsType = var.dns_proxy_enabled ? var.dns_type : null
        dnsServers = var.dns_proxy_enabled && var.dns_type == "CUSTOM" ? [
          for ip in var.dns_servers : {
            address = ip
          }
        ] : [{ address = "168.63.129.16" }]
      }
      planData = var.plan_data
    }
  }
  tags       = var.tags
  depends_on = [azurerm_marketplace_agreement.pacngfw]
}
