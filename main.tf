resource "azurerm_arc_machine_automanage_configuration_assignment" "arc_machine_automanage_configuration_assignments" {
  for_each = var.arc_machine_automanage_configuration_assignments

  arc_machine_id   = each.value.arc_machine_id
  configuration_id = each.value.configuration_id

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      read   = timeouts.value.read
    }
  }
}

