module "raw_bucket" {
  source      = "./modules/s3"
  bucket_name = "company-datalake-raw-gabadose"
}
module "processed_bucket" {
  source      = "./modules/s3"
  bucket_name = "company-datalake-processed-gabadose"
}
module "curated_bucket" {
  source      = "./modules/s3"
  bucket_name = "company-datalake-curated-gabadose"
}

module "iam" {
  source = "./modules/iam"
}

module "glue" {
  source                 = "./modules/glue"
  db_name                = "company_lake"
  crawler_name           = "raw-data-crawler"
  s3_path                = "s3://${module.raw_bucket.bucket_name}/transactions/"
  glue_service_role_arn  = module.iam.glue_service_role_arn
}

module "lakeformation" {
  source = "./modules/lakeformation"
  s3_arn = module.raw_bucket.bucket_arn
  glue_service_role_arn = module.iam.glue_service_role_arn
  db_name = module.glue.database_name
  depends_on = [module.glue]
}

module "lambda" {
  source = "./modules/lambda"
  glue_crawler_name = "raw-data-crawler"
  notification_email = "glody.albadose@gmail.com"
  schedule_expression = "rate(5 days)"
}