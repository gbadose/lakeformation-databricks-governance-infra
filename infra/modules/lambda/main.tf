
resource "aws_iam_role" "lambda_crawler" {
  name = "${var.lambda_function_name}-role"
  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Effect = "Allow",
      Principal = { Service = "lambda.amazonaws.com" },
      Action = "sts:AssumeRole"
    }]
  })
}

resource "aws_iam_policy" "lambda_crawler_policy" {
  name = "${var.lambda_function_name}-policy"
  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "glue:StartCrawler"
        ],
        Resource = "*" # Restrict if you want
      },
      {
        Effect = "Allow",
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ],
        Resource = "*"
      },
      {
        Effect = "Allow",
        Action = [
          "sns:Publish"
        ],
        Resource = "*" # Restrict if you want
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "lambda_attach" {
  role       = aws_iam_role.lambda_crawler.name
  policy_arn = aws_iam_policy.lambda_crawler_policy.arn
}

resource "aws_sns_topic" "lambda_notify" {
  name = "glue-crawler-notification"
}

resource "aws_sns_topic_subscription" "email" {
  topic_arn = aws_sns_topic.lambda_notify.arn
  protocol  = "email"
  endpoint  = var.notification_email
}

# Packaging: See step 5 below for instructions!
resource "aws_lambda_function" "this" {
  function_name = var.lambda_function_name
  filename      = "${path.module}/lambda_function.zip"
  handler       = "lambda_function.lambda_handler"
  runtime       = "python3.12"
  role          = aws_iam_role.lambda_crawler.arn

  environment {
    variables = {
      GLUE_CRAWLER_NAME = var.glue_crawler_name
      SNS_TOPIC_ARN     = aws_sns_topic.lambda_notify.arn
    }
  }

  source_code_hash = filebase64sha256("${path.module}/lambda_function.zip")
}

resource "aws_cloudwatch_event_rule" "schedule" {
  name                = "${var.lambda_function_name}-schedule"
  schedule_expression = var.schedule_expression
}

resource "aws_cloudwatch_event_target" "lambda" {
  rule      = aws_cloudwatch_event_rule.schedule.name
  target_id = "lambda"
  arn       = aws_lambda_function.this.arn
}

resource "aws_lambda_permission" "allow_eventbridge" {
  statement_id  = "AllowExecutionFromEventBridge"
  action        = "lambda:InvokeFunction"
  function_name = aws_lambda_function.this.function_name
  principal     = "events.amazonaws.com"
  source_arn    = aws_cloudwatch_event_rule.schedule.arn
}


