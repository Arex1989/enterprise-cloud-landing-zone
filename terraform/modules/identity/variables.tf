variable "group_prefix" {
  description = "Prefix applied to all landing-zone Entra ID groups."
  type        = string
  default     = "LZ"
}

variable "groups" {
  description = "Landing-zone administrative and operational security groups."
  type        = map(string)

  default = {
    PLATFORM_ADMINISTRATORS = "Manage shared platform services and landing-zone components."
    NETWORK_ADMINISTRATORS  = "Manage hub networking, routing, firewall and connectivity services."
    SECURITY_ADMINISTRATORS = "Manage security controls, policies, Defender and compliance settings."
    APPLICATION_DEVELOPERS  = "Deploy and manage approved application workloads."
    READONLY_AUDITORS       = "Review platform configuration, activity and compliance status."
  }
}

variable "subscription_scope" {
  description = "Azure subscription scope used for RBAC assignments."
  type        = string

  validation {
    condition     = can(regex("^/subscriptions/[0-9a-fA-F-]+$", var.subscription_scope))
    error_message = "subscription_scope must use the format /subscriptions/<subscription-id>."
  }
}