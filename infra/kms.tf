# kms.tf

resource "aws_kms_key" "cib" {
  description             = "${var.env} CIB KMS CMK"
  enable_key_rotation     = true
  deletion_window_in_days = 30
  tags = local.tags

}

resource "aws_kms_alias" "cib" {
  name          = "alias/cib"
  target_key_id = aws_kms_key.cib.key_id
}


output "cib_kms_key_id" {
  value = aws_kms_key.cib.key_id
}