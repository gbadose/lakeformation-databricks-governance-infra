resource "aws_glue_catalog_database" "this" {
  name = "company_lake"
}

resource "aws_glue_crawler" "this" {
  name          = var.crawler_name
  database_name = aws_glue_catalog_database.this.name
  role          = var.glue_service_role_arn

  s3_target {
    path = var.s3_path
  }
}
