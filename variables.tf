variable "container_registry_cache_rule_lookup" {
  description = <<EOT
Map of container_registry_cache_rule_lookup, attributes below
Required:
    - container_registry_id
    - name
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    container_registry_id = string
    name                  = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.container_registry_cache_rule_lookup : (
        (can(regex("^[a-zA-Z0-9]+(-[a-zA-Z0-9]+)*$", v.name))) && (length(v.name) >= 5 && length(v.name) <= 49)
      )
    ])
    error_message = "all of: alpha numeric characters optionally separated by '-' only are allowed; must be between 5 and 49 characters"
  }
  validation {
    condition = alltrue([
      for k, v in var.container_registry_cache_rule_lookup : (
        can(regex("^(/[^/]+/[^/]+)+$", v.container_registry_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
}

