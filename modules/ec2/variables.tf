variable "sg_id" {
  description = "variable defined to pass sg id from sg module"
  type        = string
}
variable "subnet_id" {
  description = "variable defined to pass subnet_id from vpc module"
  type        = list(string) # more than 1 item will be assinged hence list of strings
  # instead of just string
}
variable "ec2_names" {
  description = "variable defined for ec2 names"
  type        = list(string)
  default     = ["WebServer1", "WebServer2", "Webserver3"]
}