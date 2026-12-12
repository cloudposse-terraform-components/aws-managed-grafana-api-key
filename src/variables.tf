variable "region" {
  type        = string
  description = "AWS Region"
}

variable "grafana_component_name" {
  type        = string
  description = "The name of the Grafana component"
  default     = "managed-grafana/workspace"
}

variable "ssm_path_format_api_key" {
  type        = string
  description = "The path in AWS SSM to the Grafana API Key provisioned with this component"
  default     = "/grafana/%s/api_key"
}

variable "key_role" {
  type        = string
  description = "Specifies the permission level of the API key. Valid values are VIEWER, EDITOR, or ADMIN."
  default     = "ADMIN"
}

variable "minutes_to_live" {
  type        = number
  description = "Specifies the time in minutes until the API key expires. Keys can be valid for up to 30 days."
  default     = 43200 # 30 days
}

variable "rotation_minutes" {
  type        = number
  description = <<-EOT
    Specifies the time in minutes after the API key is created at which it is flagged for rotation.
    Set it lower than `minutes_to_live` so that drift detection reports the pending rotation while the current key is still valid.
    It should not be greater than `minutes_to_live` (this is not validated).
    If not set, defaults to `minutes_to_live`, so the key is flagged for rotation when it expires.
    EOT
  default     = null

  validation {
    condition     = var.rotation_minutes == null || try(var.rotation_minutes > 0 && floor(var.rotation_minutes) == var.rotation_minutes, false)
    error_message = "The `rotation_minutes` must be a whole number greater than 0."
  }
}
