variable "storage_account_queue_properties" {
  description = <<EOT
Map of storage_account_queue_properties, attributes below
Required:
    - storage_account_id
Optional:
    - cors_rule (block):
        - allowed_headers (required)
        - allowed_methods (required)
        - allowed_origins (required)
        - exposed_headers (required)
        - max_age_in_seconds (required)
    - hour_metrics (block):
        - include_apis (optional)
        - retention_policy_days (optional)
        - version (required)
    - logging (block):
        - delete (required)
        - read (required)
        - retention_policy_days (optional)
        - version (required)
        - write (required)
    - minute_metrics (block):
        - include_apis (optional)
        - retention_policy_days (optional)
        - version (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    storage_account_id = string
    cors_rule = optional(list(object({
      allowed_headers    = list(string)
      allowed_methods    = list(string)
      allowed_origins    = list(string)
      exposed_headers    = list(string)
      max_age_in_seconds = number
    })))
    hour_metrics = optional(object({
      include_apis          = optional(bool)
      retention_policy_days = optional(number)
      version               = string
    }))
    logging = optional(object({
      delete                = bool
      read                  = bool
      retention_policy_days = optional(number)
      version               = string
      write                 = bool
    }))
    minute_metrics = optional(object({
      include_apis          = optional(bool)
      retention_policy_days = optional(number)
      version               = string
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.cors_rule == null || (length(v.cors_rule) <= 5)
      )
    ])
    error_message = "Each cors_rule list must contain at most 5 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        can(regex("^(/[^/]+/[^/]+)+$", v.storage_account_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.cors_rule == null || alltrue([for item in v.cors_rule : (alltrue([for x in item.allowed_origins : length(x) > 0]))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.cors_rule == null || alltrue([for item in v.cors_rule : (alltrue([for x in item.allowed_methods : contains(["DELETE", "GET", "HEAD", "MERGE", "POST", "OPTIONS", "PUT"], x)]))])
      )
    ])
    error_message = "must be one of: \"DELETE\", \"GET\", \"HEAD\", \"MERGE\", \"POST\", \"OPTIONS\", \"PUT\""
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.cors_rule == null || alltrue([for item in v.cors_rule : (item.max_age_in_seconds >= 0 && item.max_age_in_seconds <= 2000000000)])
      )
    ])
    error_message = "must be between 0 and 2000000000"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.hour_metrics == null || (length(v.hour_metrics.version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.hour_metrics == null || (v.hour_metrics.retention_policy_days == null || (v.hour_metrics.retention_policy_days >= 1 && v.hour_metrics.retention_policy_days <= 365))
      )
    ])
    error_message = "must be between 1 and 365"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.logging == null || (length(v.logging.version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.logging == null || (v.logging.retention_policy_days == null || (v.logging.retention_policy_days >= 1 && v.logging.retention_policy_days <= 365))
      )
    ])
    error_message = "must be between 1 and 365"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.minute_metrics == null || (length(v.minute_metrics.version) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.storage_account_queue_properties : (
        v.minute_metrics == null || (v.minute_metrics.retention_policy_days == null || (v.minute_metrics.retention_policy_days >= 1 && v.minute_metrics.retention_policy_days <= 365))
      )
    ])
    error_message = "must be between 1 and 365"
  }
}

