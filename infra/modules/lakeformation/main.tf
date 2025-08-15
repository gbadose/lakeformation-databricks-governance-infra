resource "aws_lakeformation_resource" "this" {
  arn                     = var.s3_arn
  use_service_linked_role = true
}

resource "aws_lakeformation_permissions" "crawler_data_location" {
  principal   = var.glue_service_role_arn
  permissions = ["DATA_LOCATION_ACCESS"]

  data_location {
    arn = var.s3_arn
  }

  depends_on = [aws_lakeformation_resource.this]
}

resource "aws_lakeformation_permissions" "crawler_db" {
  principal   = var.glue_service_role_arn
  permissions = ["CREATE_TABLE", "ALTER", "DESCRIBE"]

  database {
    name = var.db_name
  }

  # If your Glue DB is created in a different module, you don't need this:
  # depends_on = [module.glue]
}


