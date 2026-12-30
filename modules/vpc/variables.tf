variable "vpc_cidr" {
  description = "variable created for vpc cidr"
  type        = string
}
variable "subnet_cidr" {
  description = "variable created to define subnets"
  type        = list(string) # whenever we have more than 1 value for a 
  # variable, we use list(strings)   
}

variable "subnet_names" {
  description = "variable defined for subnet names"
  type        = list(string)
  default     = ["Public-subnet-1", "Public-subnet-2", "Public-subnet-3"]

}