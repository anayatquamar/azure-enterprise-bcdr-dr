variable "resource_group_name" {
  type    = string
  default = "rg-bcdr-recovery-prod"
}

variable "dr_location" {
  type    = string
  default = "centralus"
}

variable "vault_name" {
  type    = string
  default = "rsv-enterprise-bcdr-prod"
}
