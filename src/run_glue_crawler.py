import boto3

region = 'us-east-1'
crawler_name = 'transactions_crawler'
glue = boto3.client('glue', region_name=region)

try:
    response = glue.start_crawler(Name=crawler_name)
    print(f"Started crawler: {crawler_name}")
except glue.exceptions.CrawlerRunningException:
    print(f"Crawler '{crawler_name}' is already running.")
except Exception as e:
    print(f"Error starting crawler: {e}")

# Print region and AWS identity
print("Region in use:", boto3.Session().region_name)
print("Caller identity:", boto3.client(
    'sts', region_name=region).get_caller_identity())
