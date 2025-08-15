variable "lambda_function_name" {
  default = "trigger-glue-crawler"
}
variable "glue_crawler_name" {}
variable "schedule_expression" {
  default = "rate(1 day)"
}
variable "notification_email" {}