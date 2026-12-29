```bash
grep -n 'resource "aws_elasticache_cluster" "deprecated_old"' /opt/terraform/resources/aws_elasticache_cluster_redis.tf
sed -i 's|resource "aws_elasticache_cluster" "deprecated_old"|resource "aws_elasticache_cluster" "redis"|g' /opt/terraform/resources/aws_elasticache_cluster_redis.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_elasticache_cluster_redis.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_elasticache_cluster_redis.tf` contained a drifted/misconfigured value (`resource "aws_elasticache_cluster" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
