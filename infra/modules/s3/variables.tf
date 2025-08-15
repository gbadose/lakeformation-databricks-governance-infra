variable bucket_name {
  type        = string
  default     = ""
  description = "The name of the S3 bucket"
}

variable "kms_key_arn" {
  type        = string
  default     = ""
  description = "The ARN of the KMS key to use for server-side encryption"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "A map of tags to assign to the bucket"
}