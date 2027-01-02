```bash
grep -n 'resource "aws_iam_role" "legacy_vpc_v1"' /opt/terraform/resources/aws_iam_role_eks_node.tf
sed -i 's|resource "aws_iam_role" "legacy_vpc_v1"|resource "aws_iam_role" "eks_node"|g' /opt/terraform/resources/aws_iam_role_eks_node.tf
grep -nE 'resource|module|variable|output' /opt/terraform/resources/aws_iam_role_eks_node.tf
```

**Root cause & fix:** The pre-staged file `/opt/terraform/resources/aws_iam_role_eks_node.tf` contained a drifted/misconfigured value (`resource "aws_iam_role" "legacy_vpc_v1"`). Updating it in place with `sed -i` preserves the full production syntax and avoids rewriting the entire file.
