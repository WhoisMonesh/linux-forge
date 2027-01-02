```bash
grep -n 'resource "aws_ecs_cluster" "legacy_vpc_v1"' /opt/terraform/resources/aws_ecs_cluster_apps.tf
sed -i 's|resource "aws_ecs_cluster" "legacy_vpc_v1"|resource "aws_ecs_cluster" "apps"|g' /opt/terraform/resources/aws_ecs_cluster_apps.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_ecs_cluster_apps.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_ecs_cluster_apps.tf` contained a drifted/misconfigured value (`resource "aws_ecs_cluster" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
