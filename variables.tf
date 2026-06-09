provider "aws" {
  region = "eu-west-1"
}
variable "blue_weight" {
  type        = number
  description = "Traffic weight for Blue environment"
  default     = 100
}

variable "green_weight" {
  type        = number
  description = "Traffic weight for Green environment"
  default     = 0
}
variable "prefix" {
  type        = string
  description = "Project prefix for naming resources"
}