import json
import os

import boto3

ORDER_EVENTS_QUEUE_URL = os.environ["ORDER_EVENTS_QUEUE_URL"]
sqs = boto3.client("sqs")


def publish_order_created(order_id: int, customer_id: str) -> None:
    sqs.send_message(
        QueueUrl=ORDER_EVENTS_QUEUE_URL,
        MessageBody=json.dumps({"type": "order.created", "order_id": order_id, "customer_id": customer_id}),
    )
