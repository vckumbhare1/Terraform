variable "vpc_id" {
  description = "this is your vpc id"
  type = string
}
variable "public_cidr_azs" {
  description = "Public subnet CIDRs"
  type        = list(string)
}

variable "private_cidr_azs" {
  description = "Private subnet CIDRs"
  type        = list(string)
}

variable "azs" {
  description = "Availability Zones"
  type        = list(string)
}

variable "igw_id" {
  description = "Internet Gateway ID"
  type        = string
}