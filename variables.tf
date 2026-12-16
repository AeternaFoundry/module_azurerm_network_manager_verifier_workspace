variable "network_manager_verifier_workspaces" {
  description = <<EOT
Map of network_manager_verifier_workspaces, attributes below
Required:
    - location
    - name
    - network_manager_id
Optional:
    - description
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location           = string
    name               = string
    network_manager_id = string
    description        = optional(string)
    tags               = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspaces : (
        can(regex("^[a-zA-Z0-9\\_\\.\\-]{1,64}$", v.name))
      )
    ])
    error_message = "name must be between 1 and 64 characters long and can only contain letters, numbers, underscores(_), periods(.), and hyphens(-)."
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspaces : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspaces : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_verifier_workspaces : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 5 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

