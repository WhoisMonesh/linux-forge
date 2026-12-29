```bash
grep -n 'resource "aws_ecs_cluster" "deprecated_old"' /opt/terraform/resources/aws_ecs_cluster_apps.tf
sed -i 's|resource "aws_ecs_cluster" "deprecated_old"|resource "aws_ecs_cluster" "apps"|g' /opt/terraform/resources/aws_ecs_cluster_apps.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_ecs_cluster_apps.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_ecs_cluster_apps.tf` contained a drifted/misconfigured value (`resource "aws_ecs_cluster" "deprecated_old"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
