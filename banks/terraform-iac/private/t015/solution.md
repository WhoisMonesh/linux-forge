```bash
grep -n 'resource "aws_eks_cluster" "legacy_vpc_v1"' /opt/terraform/resources/aws_eks_cluster_core.tf
sed -i 's|resource "aws_eks_cluster" "legacy_vpc_v1"|resource "aws_eks_cluster" "core"|g' /opt/terraform/resources/aws_eks_cluster_core.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_eks_cluster_core.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_eks_cluster_core.tf` contained a drifted/misconfigured value (`resource "aws_eks_cluster" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
