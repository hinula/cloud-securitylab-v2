variable "aws_region" {
  description = "LocalStack üzerinde kullanılacak AWS bölgesi"
  type        = string
  default     = "us-east-1"
}

variable "lab_prefix" {
  description = "Lab kaynaklarının isim ön eki"
  type        = string
  default     = "cloudsec"
}
