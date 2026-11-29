# proofline-demo

A made-up order service used to evaluate Proofline. Nothing here is deployed.

- `app/` Python service that runs on AWS ECS (Fargate)
- `infra/` Terraform for the service, its IAM role and its config bucket
- `migrations/` PostgreSQL schema

## Local setup

1. Start PostgreSQL locally and run the files in `migrations/` in order.
2. Set `DATABASE_URL` and `CONFIG_BUCKET` in your shell.
3. Run `python -m app.main`.
