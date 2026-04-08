variable "location" {
  type    = string
  default = "centralus"
}

variable "resource_group_name" {
  type    = string
  default = "my-aks-cluster_group-new"
}

variable "aks_name" {
  type    = string
  default = "my-aks-cluster-new"
}

variable "acr_name" {
  type    = string
  default = "srinivasacrnew"
}

variable "keyvault_name" {
  type    = string
  default = "srinivas-kv-01-new"
}
