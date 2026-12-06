variable "rgs" {
  description = "Map of Azure Resource Groups to provision."
  type = map(object({
    name     = string
    location = string
    tags     = optional(map(string), {})
  }))
}
