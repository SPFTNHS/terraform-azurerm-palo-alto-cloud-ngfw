# tag parameters
variable "default_tags_enabled" {
  description = "Option to enable or disable default tags."
  type        = bool
  default     = true
}

variable "extra_tags" {
  description = "Extra tags to set on each created resource."
  type        = map(string)
  default     = {}
}

variable "public_ip_extra_tags" {
  description = "Extra tags to set on the public ip."
  type        = map(string)
  default     = {}
}

variable "rule_stack_extra_tags" {
  description = "Extra tags to set on the rule stack."
  type        = map(string)
  default     = {}
}

variable "pa-cloud_extra_tags" {
  description = "Extra tags to set on the Palo Alto Cloud NGFW."
  type        = map(string)
  default     = {}
}
