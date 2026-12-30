variable "resource_actions" {
  description = <<EOT
Map of resource_actions, attributes below
Required:
    - method
    - resource_url
Optional:
    - action
    - api_version
    - body
    - headers
    - query_parameters
    - response_export_values
    - retry
    - when
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    method                 = string
    resource_url           = string
    action                 = optional(string)
    api_version            = optional(string)
    body                   = optional(any)
    headers                = optional(map(string))
    query_parameters       = optional(map(any))
    response_export_values = optional(map(string))
    retry = optional(object({
      error_message_regex = list(string)
    }))
    when = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.api_version == null || (contains(["v1.0", "beta"], v.api_version))
      )
    ])
    error_message = "must be one of: \"v1.0\", \"beta\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.when == null || (contains(["apply", "destroy"], v.when))
      )
    ])
    error_message = "must be one of: \"apply\", \"destroy\""
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (length(distinct(v.retry.error_message_regex)) == length(v.retry.error_message_regex))
      )
    ])
    error_message = "must not contain duplicate values"
  }
  validation {
    condition = alltrue([
      for k, v in var.resource_actions : (
        v.retry == null || (length(v.retry.error_message_regex) >= 1)
      )
    ])
    error_message = "must have at least 1 elements"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

