variable "arc_machine_automanage_configuration_assignments" {
  description = <<EOT
Map of arc_machine_automanage_configuration_assignments, attributes below
Required:
    - arc_machine_id
    - configuration_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    arc_machine_id   = string
    configuration_id = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 4 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

