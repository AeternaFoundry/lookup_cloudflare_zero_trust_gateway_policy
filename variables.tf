variable "zero_trust_gateway_policy_lookup" {
  description = <<EOT
Map of zero_trust_gateway_policy_lookup, attributes below
Optional:
    - account_id
    - filter
    - rule_id
EOT

  type = map(object({
    account_id = optional(string)
    filter = optional(object({
      direction = optional(string)
      filter    = optional(list(string))
      order_by  = optional(string)
      search    = optional(string)
    }))
    rule_id = optional(string)
  }))
}

