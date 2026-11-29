import json
import os

import boto3
import psycopg

from app.events import publish_order_created

CONFIG_BUCKET = os.environ["CONFIG_BUCKET"]
DATABASE_URL = os.environ["DATABASE_URL"]

s3 = boto3.client("s3")


def load_config():
    """Read startup configuration from S3. The service cannot start without it."""
    obj = s3.get_object(Bucket=CONFIG_BUCKET, Key="orders/config.json")
    return json.loads(obj["Body"].read())


def create_order(customer_id: str, amount_cents: int) -> int:
    with psycopg.connect(DATABASE_URL) as conn:
        row = conn.execute(
            "INSERT INTO orders (customer_id, amount_cents) VALUES (%s, %s) RETURNING id",
            (customer_id, amount_cents),
        ).fetchone()
    publish_order_created(row[0], customer_id)
    return row[0]


CONFIG = load_config()
