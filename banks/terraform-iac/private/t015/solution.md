```bash
grep -n 'LEGACY_RESOURCE_t015' /opt/terraform/resources/aws_eks_cluster_core.tf
sed -i 's|LEGACY_RESOURCE_t015|resource "aws_eks_cluster" "core"|g' /opt/terraform/resources/aws_eks_cluster_core.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_eks_cluster_core.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_eks_cluster_core.tf` contained a drifted/misconfigured value (`LEGACY_RESOURCE_t015`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
