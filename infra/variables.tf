variable "image_repository" { type = string }
variable "image_tag" { type = string }
variable "database_url" {
  type      = string
  sensitive = true
}
variable "cluster_arn" { type = string }
variable "private_subnet_ids" { type = list(string) }
variable "orders_security_group_id" { type = string }
