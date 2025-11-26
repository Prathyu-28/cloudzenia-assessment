variable "aws_region" {
  type    = string
  default = "us-east-1"
}

variable "project" {
  type    = string
  default = "assessment"
}

variable "ecr_image" {
  type        = string
  description = "ECR image URI (repo:tag)"
}

