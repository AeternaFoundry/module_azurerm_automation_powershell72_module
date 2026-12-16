variable "automation_powershell72_modules" {
  description = <<EOT
Map of automation_powershell72_modules, attributes below
Required:
    - automation_account_id
    - name
    - module_link (block):
        - hash (optional, block):
            - algorithm (required)
            - value (required)
        - uri (required)
Optional:
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    automation_account_id = string
    name                  = string
    tags                  = optional(map(string))
    module_link = object({
      hash = optional(object({
        algorithm = string
        value     = string
      }))
      uri = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_powershell72_modules : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_powershell72_modules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.automation_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_powershell72_modules : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

