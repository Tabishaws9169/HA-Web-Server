variable "sg_id" {
  description = "Security group for ALB"
  type        = string
}

variable "subnets" {
  description = "variable for subnets"
  type        = list(string)

}
variable "vpc_id" {
  description = "variable for VPC ID"
  type        = string
}

variable "ec2-instance" {
  description = "variable created for ec2 instance"
  type        = list(string)

}