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
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >=1.7.3 |
| <a name="requirement_azapi"></a> [azapi](#requirement\_azapi) | 1.12.1 |
| <a name="requirement_azurecaf"></a> [azurecaf](#requirement\_azurecaf) | ~> 1.2, >= 1.2.22 |
| <a name="requirement_azurerm"></a> [azurerm](#requirement\_azurerm) | >= 3.115 |
| <a name="requirement_time"></a> [time](#requirement\_time) | 0.10.0 |

## Providers

| Name | Version |
|------|---------|
| <a name="provider_azapi"></a> [azapi](#provider\_azapi) | 1.12.1 |
| <a name="provider_azurerm"></a> [azurerm](#provider\_azurerm) | 4.1.0 |

## Modules

No modules.

## Resources

| Name | Type |
|------|------|
| [azapi_resource.palo_alto_cloud_ngfw](https://registry.terraform.io/providers/Azure/azapi/1.12.1/docs/resources/resource) | resource |
| [azapi_resource.palo_alto_cloud_ngfw_rule_stack](https://registry.terraform.io/providers/Azure/azapi/1.12.1/docs/resources/resource) | resource |
| [azapi_resource.vwan](https://registry.terraform.io/providers/Azure/azapi/1.12.1/docs/resources/resource) | resource |
| [azurerm_public_ip.pa](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/resources/public_ip) | resource |
| [azurerm_resource_group.rg](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/resource_group) | data source |
| [azurerm_subnet.private](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/subnet) | data source |
| [azurerm_subnet.public](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/subnet) | data source |
| [azurerm_virtual_hub.vhub](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/virtual_hub) | data source |
| [azurerm_virtual_network.vnet](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs/data-sources/virtual_network) | data source |

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_additionalPrefix"></a> [additionalPrefix](#input\_additionalPrefix) | Additional private ranges | `list(string)` | `[]` | no |
| <a name="input_default_tags_enabled"></a> [default\_tags\_enabled](#input\_default\_tags\_enabled) | Option to enable or disable default tags. | `bool` | `true` | no |
| <a name="input_dnsServers"></a> [dnsServers](#input\_dnsServers) | DNS servers | `list(string)` | `[]` | no |
| <a name="input_enableDnsProxy"></a> [enableDnsProxy](#input\_enableDnsProxy) | enable or disable DNS proxy | `bool` | n/a | yes |
| <a name="input_enableEgressNat"></a> [enableEgressNat](#input\_enableEgressNat) | enable or disable Egress NAT | `bool` | n/a | yes |
| <a name="input_enabledDnsType"></a> [enabledDnsType](#input\_enabledDnsType) | DNS type | `string` | `"AZURE"` | no |
| <a name="input_extra_tags"></a> [extra\_tags](#input\_extra\_tags) | Extra tags to set on each created resource. | `map(string)` | `{}` | no |
| <a name="input_firewall_name"></a> [firewall\_name](#input\_firewall\_name) | name fo the firewall | `string` | n/a | yes |
| <a name="input_managed_by"></a> [managed\_by](#input\_managed\_by) | Managed by Azure or Panorma | `string` | n/a | yes |
| <a name="input_networkType"></a> [networkType](#input\_networkType) | Network type for the deployment | `string` | n/a | yes |
| <a name="input_pa-cloud_extra_tags"></a> [pa-cloud\_extra\_tags](#input\_pa-cloud\_extra\_tags) | Extra tags to set on the Palo Alto Cloud NGFW. | `map(string)` | `{}` | no |
| <a name="input_panorma_registration_string"></a> [panorma\_registration\_string](#input\_panorma\_registration\_string) | Panorama registration string | `string` | `""` | no |
| <a name="input_private_subnet_name"></a> [private\_subnet\_name](#input\_private\_subnet\_name) | name of the private subnet | `string` | n/a | yes |
| <a name="input_public_ip_extra_tags"></a> [public\_ip\_extra\_tags](#input\_public\_ip\_extra\_tags) | Extra tags to set on the public ip. | `map(string)` | `{}` | no |
| <a name="input_public_subnet_name"></a> [public\_subnet\_name](#input\_public\_subnet\_name) | name of the public subnet | `string` | n/a | yes |
| <a name="input_resource_group_name"></a> [resource\_group\_name](#input\_resource\_group\_name) | name of the resource group | `string` | n/a | yes |
| <a name="input_rule_stack_extra_tags"></a> [rule\_stack\_extra\_tags](#input\_rule\_stack\_extra\_tags) | Extra tags to set on the rule stack. | `map(string)` | `{}` | no |
| <a name="input_virtual_hub_name"></a> [virtual\_hub\_name](#input\_virtual\_hub\_name) | name of the virtual hub | `string` | n/a | yes |
| <a name="input_virtual_network_name"></a> [virtual\_network\_name](#input\_virtual\_network\_name) | name of the virtual network | `string` | n/a | yes |

## Outputs

No outputs.
<!-- END_TF_DOCS -->
