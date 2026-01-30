variable "public_subnet" {
  type        = list(string)
  description = "List of public subnet IDs"
}

variable "public_cidr_azs" {
  type        = list(string)
  description = "List of public CIDR blocks or AZs"
}
