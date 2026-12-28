```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_elasticache_cluster_redis.tf
resource "aws_elasticache_cluster" "redis" {
  engine = "redis"
}
EOF
```
