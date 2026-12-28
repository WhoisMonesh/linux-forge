```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_sns_topic_alerts.tf
resource "aws_sns_topic" "alerts" {
  name = "ops-alerts"
}
EOF
```
