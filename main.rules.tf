# rules
resource "azurerm_palo_alto_local_rulestack_rule" "this" {
  for_each = var.managed_by == "AZURE" && var.local_rule_stack_rules != null ? var.local_rule_stack_rules : {}

  name                      = each.key
  rulestack_id              = azurerm_palo_alto_local_rulestack.this[0].id
  enabled                   = each.value.enabled
  priority                  = each.value.priority
  action                    = each.value.action_type
  description               = try(each.value.description, null)
  protocol                  = try(each.value.protocol, null)
  protocol_ports            = try(each.value.protocol_ports, null)
  audit_comment             = try(each.value.audit_comment, null)
  decryption_rule_type      = each.value.decryption_rule_type
  inspection_certificate_id = try(each.value.inspection_certificate_id, null)

  dynamic "category" {
    for_each = each.value.category != null ? [1] : []
    content {
      feeds       = try(category.feeds, null)
      custom_urls = try(category.custom_urls, null)
    }
  }
  applications = each.value.applications

  source {
    cidrs                           = try(each.value.source.cidrs, null)
    countries                       = try(each.value.source.countries, null)
    feeds                           = try(each.value.source.feeds, null)
    local_rulestack_prefix_list_ids = try(each.value.source.local_rulestack_prefix_list_ids, null)
  }

  destination {
    cidrs                           = try(each.value.destination.cidrs, null)
    countries                       = try(each.value.destination.countries, null)
    feeds                           = try(each.value.destination.feeds, null)
    local_rulestack_fqdn_list_ids   = try(each.value.destination.local_rulestack_fqdn_list_ids, null)
    local_rulestack_prefix_list_ids = try(each.value.destination.local_rulestack_prefix_list_ids, null)
  }

  tags = var.tags
}

# prefix list
resource "azurerm_palo_alto_local_rulestack_prefix_list" "this" {
  for_each = var.managed_by == "AZURE" && var.local_rule_stack_prefix_list != null ? var.local_rule_stack_prefix_list : {}

  name         = each.key
  rulestack_id = azurerm_palo_alto_local_rulestack.this[0].id
  prefix_list  = each.value.prefix_list
}

# fqdn list
resource "azurerm_palo_alto_local_rulestack_fqdn_list" "this" {
  for_each = var.managed_by == "AZURE" && var.local_rulestack_fqdn_list != null ? var.local_rulestack_fqdn_list : {}

  name         = each.key
  rulestack_id = azurerm_palo_alto_local_rulestack.this[0].id

  fully_qualified_domain_names = each.value.fully_qualified_domain_names
}

# certificate list
resource "azurerm_palo_alto_local_rulestack_certificate" "this" {
  for_each = var.managed_by == "AZURE" && var.local_rulestack_certificate != null ? var.local_rulestack_certificate : {}

  name                     = each.key
  rulestack_id             = azurerm_palo_alto_local_rulestack.this[0].id
  key_vault_certificate_id = try(each.value.key_vault_certificate_id, null)
  self_signed              = try(each.value.self_signed, null)
}
