import boto3
import os

def lambda_handler(event, context):
    glue = boto3.client("glue")
    sns = boto3.client("sns")
    crawler_name = os.environ["GLUE_CRAWLER_NAME"]
    sns_topic_arn = os.environ["SNS_TOPIC_ARN"]
    try:
        glue.start_crawler(Name=crawler_name)
        sns.publish(
            TopicArn=sns_topic_arn,
            Subject="Glue Crawler Started",
            Message=f"Started Glue Crawler: {crawler_name} in Lambda run."
        )
        return {"status": "started", "crawler": crawler_name}
    except glue.exceptions.CrawlerRunningException:
        sns.publish(
            TopicArn=sns_topic_arn,
            Subject="Glue Crawler Already Running",
            Message=f"Glue Crawler '{crawler_name}' is already running."
        )
        return {"status": "already running", "crawler": crawler_name}
    except Exception as e:
        sns.publish(
            TopicArn=sns_topic_arn,
            Subject="Glue Crawler Failure",
            Message=f"Error running Glue crawler: {str(e)}"
        )
        return {"status": "error", "error": str(e)}
