resource "aws_ecs_task_definition" "orders" {
  family                   = "orders"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 256
  memory                   = 512
  task_role_arn            = aws_iam_role.orders_task.arn
  execution_role_arn       = aws_iam_role.orders_execution.arn

  container_definitions = jsonencode([
    {
      name      = "orders"
      image     = "${var.image_repository}:${var.image_tag}"
      essential = true
      environment = [
        { name = "CONFIG_BUCKET", value = aws_s3_bucket.config.bucket },
        { name = "DATABASE_URL", value = var.database_url },
        { name = "ORDER_EVENTS_QUEUE_URL", value = aws_sqs_queue.order_events.url },
      ]
    }
  ])
}

resource "aws_ecs_service" "orders" {
  name            = "orders"
  cluster         = var.cluster_arn
  task_definition = aws_ecs_task_definition.orders.arn
  desired_count   = 2
  launch_type     = "FARGATE"

  network_configuration {
    subnets         = var.private_subnet_ids
    security_groups = [var.orders_security_group_id]
  }
}
