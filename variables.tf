variable "resource_group_name" {
  description = "name of the resource group"
  type        = string
}


variable "networkType" {
  description = "Network type for the deployment"
  type        = string

  validation {
    condition     = contains(["VNET", "VWAN"], var.networkType)
    error_message = "The network type must be either 'VNET' or 'VWAN'"
  }
}

variable "virtual_hub_name" {
  description = "name of the virtual hub"
  type        = string
}

variable "virtual_network_name" {
  description = "name of the virtual network"
  type        = string
}

variable "private_subnet_name" {
  description = "name of the private subnet"
  type        = string
}

variable "public_subnet_name" {
  description = "name of the public subnet"
  type        = string
}

variable "firewall_name" {
  description = "name fo the firewall"
  type        = string
}

variable "managed_by" {
  description = "Managed by Azure or Panorma"
  type        = string

  validation {
    condition     = contains(["AZURE", "PANORAMA"], var.managed_by)
    error_message = "The 'managed_by' must be either 'AZURE' or 'PANORAMA'"
  }
}

variable "panorma_registration_string" {
  description = "Panorama registration string"
  type        = string
  default     = ""
}

variable "enableEgressNat" {
  description = "enable or disable Egress NAT"
  type        = bool
}

variable "enableDnsProxy" {
  description = "enable or disable DNS proxy"
  type        = bool
}

variable "enabledDnsType" {
  description = "DNS type"
  type        = string
  default     = "AZURE"

  validation {
    condition     = contains(["AZURE", "CUSTOM"], var.enabledDnsType)
    error_message = "The 'enabledDnsType' must be either 'AZURE' or 'CUSTOM'"
  }
}

variable "dnsServers" {
  description = "DNS servers"
  type        = list(string)
  default     = []
}

variable "additionalPrefix" {
  description = "Additional private ranges"
  type        = list(string)
  default     = []
}
