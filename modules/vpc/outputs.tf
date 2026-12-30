output "vpc_id" {
  value = aws_vpc.my_vpc.id
}
output "subnet_id" {
  value = aws_subnet.subnets.*.id # very important !
  # variable has more than 1 value
  # thats why we are using * here
  # to include all the values assigned
}