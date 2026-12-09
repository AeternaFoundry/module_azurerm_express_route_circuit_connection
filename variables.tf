variable "express_route_circuit_connections" {
  description = <<EOT
Map of express_route_circuit_connections, attributes below
Required:
    - address_prefix_ipv4
    - name
    - peer_peering_id
    - peering_id
Optional:
    - address_prefix_ipv6
    - authorization_key
    - authorization_key_key_vault_id (with authorization_key_key_vault_secret_name, reads authorization_key from Key Vault instead)
    - authorization_key_key_vault_secret_name (with authorization_key_key_vault_id, reads authorization_key from Key Vault instead)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    address_prefix_ipv4                     = string
    name                                    = string
    peer_peering_id                         = string
    peering_id                              = string
    address_prefix_ipv6                     = optional(string)
    authorization_key                       = optional(string)
    authorization_key_key_vault_id          = optional(string)
    authorization_key_key_vault_secret_name = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.express_route_circuit_connections : (
        can(regex("^(([a-zA-Z0-9])|([a-zA-Z0-9][a-zA-Z0-9_.-]{0,78}[a-zA-Z0-9_]))$", v.name))
      )
    ])
    error_message = "must be between 1 and 80 characters in length and must begin with a letter or number, end with a letter, number or underscore, and may contain only letters, numbers, underscores, periods, or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.express_route_circuit_connections : (
        v.authorization_key == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.authorization_key)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

