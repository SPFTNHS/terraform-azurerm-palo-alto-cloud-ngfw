locals {
  resource_group_id = provider::azapi::build_resource_id("/subscriptions/${data.azurerm_subscription.current.subscription_id}", "Microsoft.Resources/resourceGroups", var.resource_group_name)
}
