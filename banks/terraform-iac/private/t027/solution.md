```bash
grep -n 'LEGACY_RESOURCE_t027' /opt/terraform/resources/aws_sqs_queue_jobs.tf
sed -i 's|LEGACY_RESOURCE_t027|resource "aws_sqs_queue" "jobs"|g' /opt/terraform/resources/aws_sqs_queue_jobs.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_sqs_queue_jobs.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_sqs_queue_jobs.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t027`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
