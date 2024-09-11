data "azurerm_resource_group" "rg" {
  name = var.resource_group_name
}

data "azurerm_virtual_hub" "vhub" {
  count               = var.networkType == "VWAN" ? 1 : 0
  name                = var.virtual_hub_name
  resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_virtual_network" "vnet" {
  count               = var.networkType == "VNET" ? 1 : 0
  name                = var.virtual_network_name
  resource_group_name = data.azurerm_resource_group.rg.name
}

data "azurerm_subnet" "private" {
  count                = var.networkType == "VNET" ? 1 : 0
  name                 = var.private_subnet_name
  virtual_network_name = var.virtual_network_name
  resource_group_name  = data.azurerm_resource_group.rg.name
}

data "azurerm_subnet" "public" {
  count                = var.networkType == "VNET" ? 1 : 0
  name                 = var.public_subnet_name
  virtual_network_name = var.virtual_network_name
  resource_group_name  = data.azurerm_resource_group.rg.name
}

resource "azurerm_public_ip" "pa" {
  name                = "${var.firewall_name}-pip"
  location            = data.azurerm_resource_group.rg.location
  resource_group_name = data.azurerm_resource_group.rg.name
  allocation_method   = "Static"
  sku                 = "Standard"

  tags = merge(local.default_tags, var.extra_tags, var.public_ip_extra_tags)
}

resource "azapi_resource" "palo_alto_cloud_ngfw_rule_stack" {
  count     = var.managed_by == "AZURE" ? 1 : 0
  type      = "PaloAltoNetworks.Cloudngfw/localRulestacks@2023-10-10-preview"
  name      = "${var.firewall_name}-lrs"
  parent_id = data.azurerm_resource_group.rg.id
  location  = data.azurerm_resource_group.rg.location
  body = jsonencode({
    properties = {
      scope       = "LOCAL"
      defaultMode = "IPS"
    }
  })

  tags = merge(local.default_tags, var.extra_tags, var.rule_stack_extra_tags)
}

resource "azapi_resource" "vwan" {
  count     = var.networkType == "VWAN" ? 1 : 0
  type      = "Microsoft.Network/networkVirtualAppliances@2023-04-01"
  name      = var.firewall_name
  parent_id = data.azurerm_resource_group.rg.id
  location  = data.azurerm_resource_group.rg.location
  body = jsonencode({
    properties = {
      delegation = {
        serviceName = "PaloAltoNetworks.Cloudngfw/firewalls"
      }
      virtualHub = {
        id = data.azurerm_virtual_hub.vhub[0].id
      }
    }
  })
}

resource "azapi_resource" "palo_alto_cloud_ngfw" {
  type      = "PaloAltoNetworks.Cloudngfw/firewalls@2023-10-10-preview"
  name      = var.firewall_name
  parent_id = data.azurerm_resource_group.rg.id
  location  = data.azurerm_resource_group.rg.location

  body = jsonencode({
    properties = {
      marketplaceDetails = {
        offerId     = "pan_swfw_cloud_ngfw"
        publisherId = "paloaltonetworks"
      }
      associatedRulestack = var.managed_by == "AZURE" ? {
        resourceId = azapi_resource.palo_alto_cloud_ngfw_rule_stack[0].id
      } : null
      isPanoramaManaged = var.managed_by == "PANORAMA" ? "TRUE" : "FALSE"
      panoramaConfig = var.managed_by == "PANORAMA" ? {
        configString = base64encode(var.panorma_registration_string)
      } : null
      networkProfile = {
        networkType = var.networkType
        publicIps = [
          {
            resourceId = azurerm_public_ip.pa.id
          }
        ]
        enableEgressNat = var.enableEgressNat ? "ENABLED" : "DISABLED"
        egressNatIp = var.enableEgressNat ? [
          {
            resourceId = azurerm_public_ip.pa.id
          }
        ] : []
        vnetConfiguration = var.networkType == "VNET" ? {
          vnet = {
            resourceId = data.azurerm_virtual_network.vnet[0].id
          }
          trustSubnet = {
            resourceId = data.azurerm_subnet.private[0].id
          }
          unTrustSubnet = {
            resourceId = data.azurerm_subnet.public[0].id
          }
        } : null
        vwanConfiguration = var.networkType == "VWAN" ? {
          networkVirtualApplianceId = azapi_resource.vwan[0].id
          vHub = {
            resourceId = data.azurerm_virtual_hub.vhub[0].id
          }
        } : null
        trustedRanges = var.additionalPrefix
      }
      dnsSettings = {
        enableDnsProxy = var.enableDnsProxy ? "ENABLED" : "DISABLED"
        enabledDnsType = var.enableDnsProxy ? var.enabledDnsType : null
        dnsServers     = var.enableDnsProxy && var.enabledDnsType == "CUSTOM" ? var.dnsServers : []
      }
      planData = {
        planId       = "panw-cloud-ngfw-payg"
        billingCycle = "MONTHLY"
      }
    }
  })

  tags = merge(local.default_tags, var.extra_tags, var.pa-cloud_extra_tags)
}
