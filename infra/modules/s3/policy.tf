variable "india_only" { type = bool default = false }

locals {
  statements = [
    {
      Sid      = "DenyInsecureTransport"
      Effect   = "Deny"
      Principal= "*"
      Action   = "s3:*"
      Resource = [aws_s3_bucket.this.arn, "${aws_s3_bucket.this.arn}/*"]
      Condition= { Bool = { "aws:SecureTransport" = "false" } }
    },
    {
      Sid      = "DenyUnencryptedObjectUploads"
      Effect   = "Deny"
      Principal= "*"
      Action   = "s3:PutObject"
      Resource = "${aws_s3_bucket.this.arn}/*"
      Condition= { StringNotEquals = { "s3:x-amz-server-side-encryption" = "aws:kms" } }
    },
    {
      Sid      = "DenyWrongKMSKey"
      Effect   = "Deny"
      Principal= "*"
      Action   = "s3:PutObject"
      Resource = "${aws_s3_bucket.this.arn}/*"
      Condition= {
        StringNotEquals = { "s3:x-amz-server-side-encryption-aws-kms-key-id" = var.kms_key_arn }
      }
    }
  ]
}

resource "aws_s3_bucket_policy" "policy" {
  bucket = aws_s3_bucket.this.id
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = var.india_only ? concat(local.statements, [{
      Sid      = "DenyNonIndiaRegionAccess",
      Effect   = "Deny",
      Principal= "*",
      Action   = "s3:*",
      Resource = [aws_s3_bucket.this.arn, "${aws_s3_bucket.this.arn}/*"],
      Condition= { StringNotEquals = { "aws:RequestedRegion" = "ap-south-1" } }
    }]) : local.statements
  })
}
