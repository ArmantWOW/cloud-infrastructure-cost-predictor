variable "aws_region" {
  description = "AWS region to deploy resources"
  default     = "us-east-1"
}

variable "docker_image" {
  description = "The Docker image to deploy"
  type        = string
  # Update this to your actual image name
  default     = "armantwow/ml-cost-api:2.0"
}

variable "instance_type" {
  description = "The size of the EC2 instance"
  type        = string
  default     = "t2.micro"
}

variable "key_name" {
  description = "The name of the AWS key pair"
  default     = "ml-project-new-key"
}