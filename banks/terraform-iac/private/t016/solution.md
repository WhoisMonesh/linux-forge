```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_ecs_cluster_apps.tf
resource "aws_ecs_cluster" "apps" {
  name = "prod-ecs"
}
EOF
```
