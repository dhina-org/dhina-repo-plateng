variable "devrgname" {
  type = string
}

variable "tags" {
  type = object({
    Env        = string
    Managed_by = string
    Billing    = string
    Budget     = number
  })
  description = "This is the standard tags"
}