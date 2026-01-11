variable "instance_name" {}
variable "subnet_id" {}
variable "security_group_ids" { type = list(string) }
variable "key_pair_name" {}
variable "user_data" {}
