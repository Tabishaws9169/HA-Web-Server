variable "vpc_cidr" {
  description = "variable created for vpc cidr"
  type        = string
}

variable "subnet_cidr" {
  description = "variable created to define subnets"
  type        = list(string)
}