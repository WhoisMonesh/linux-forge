```bash
grep -n 'resource "aws_sns_topic" "legacy_vpc_v1"' /opt/terraform/resources/aws_sns_topic_alerts.tf
sed -i 's|resource "aws_sns_topic" "legacy_vpc_v1"|resource "aws_sns_topic" "alerts"|g' /opt/terraform/resources/aws_sns_topic_alerts.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_sns_topic_alerts.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_sns_topic_alerts.tf` contained a drifted/misconfigured value (`resource "aws_sns_topic" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
