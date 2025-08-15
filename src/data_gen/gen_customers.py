import csv
import os
from faker import Faker
from datetime import datetime, timedelta
import random

fake = Faker()
output_dir = "../../sample_data/transactions"
os.makedirs(output_dir, exist_ok=True)

num_files = 10  # 10 files
records_per_file = 10_000  # 1 million per file (10M total)
start_date = datetime(2025, 1, 1)

for i in range(num_files):
    date = (start_date + timedelta(days=i)).strftime("%Y-%m-%d")
    filename = f"{output_dir}/transactions_{date}.csv"
    with open(filename, 'w', newline='') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['txn_id', 'customer_id', 'amount', 'date'])
        for j in range(records_per_file):
            writer.writerow([
                fake.uuid4(),
                fake.random_int(min=1, max=1_000_000),
                round(random.uniform(1.0, 1000.0), 2),
                date
            ])
    print(f"Generated {filename}")
