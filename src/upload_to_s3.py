import boto3
import os

s3 = boto3.client('s3')
bucket = 'company-datalake-raw-gabadose'
data_dir = os.path.join(os.path.dirname(__file__),
                        "../sample_data/transactions")

for fname in os.listdir(data_dir):
    path = os.path.join(data_dir, fname)
    print(f"Uploading {fname} to {bucket} ...")
    s3.upload_file(path, bucket, f"transactions/{fname}")
print("Upload complete.")
