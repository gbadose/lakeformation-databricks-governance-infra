variable "s3_arn" {
  description = "ARN of the S3 bucket to register with Lake Formation."
  type        = string
}
variable "glue_service_role_arn" {}
variable "db_name" {}
