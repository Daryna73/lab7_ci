variable "aws_region" {
  default = "us-east-2"
}
variable "instance_type" {
  default = "t3.micro"
}
variable "key_name" {
  description = "Назва Key Pair в AWS EC2"
}