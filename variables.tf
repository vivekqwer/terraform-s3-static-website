variable "aws_region" {
  description = "AWS region for the S3 bucket. CloudFront is a global service, but the origin bucket lives in this region."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used for tagging and resource naming."
  type        = string
  default     = "vivek-portfolio"
}

variable "environment" {
  description = "Deployment environment (e.g. dev, staging, prod)."
  type        = string
  default     = "demo"
}

variable "bucket_name" {
  description = "Base name for the S3 bucket. A random suffix is appended to guarantee global uniqueness."
  type        = string
  default     = "vivek-static-site"
}
