```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_sqs_queue_jobs.tf
resource "aws_sqs_queue" "jobs" {
  name = "async-jobs"
}
EOF
```
