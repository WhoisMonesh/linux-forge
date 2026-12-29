# [Post-Deploy Regression] Terraform Resource: aws_elasticache_cluster.redis

> **Seeded Context:** Env `{{.env}}` · Owner `{{.owner}}` · Ticket `INC-{{.ticket}}` · Node `{{.node}}`

Following the latest release window, canary verification caught a regression on **Terraform Resource: aws_elasticache_cluster.redis** (`T014`).

- **Host / File:** `/opt/terraform/resources/aws_elasticache_cluster_redis.tf`
- **Expected baseline:** **`resource "aws_elasticache_cluster" "redis"`**

**Acceptance Criteria:**
- Diagnose the drifted line inside `/opt/terraform/resources/aws_elasticache_cluster_redis.tf` without replacing the entire file with a stub.
- Restore **`resource "aws_elasticache_cluster" "redis"`** and confirm the configuration parses cleanly.
