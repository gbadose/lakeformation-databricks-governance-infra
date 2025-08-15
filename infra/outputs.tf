output "raw_bucket" {
  value = module.raw_bucket.bucket_name
}
output "processed_bucket" {
  value = module.processed_bucket.bucket_name
}
output "curated_bucket" {
  value = module.curated_bucket.bucket_name
}
output "glue_database" {
  value = module.glue.database_name
}
output "glue_crawler" {
  value = module.glue.crawler_name
}
output "lakeformation_resource_arn" {
  value = module.lakeformation.lakeformation_resource_arn
}
output "glue_service_role_arn" {
  value = module.iam.glue_service_role_arn
}
