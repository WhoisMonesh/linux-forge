```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_iam_role_eks_node.tf
resource "aws_iam_role" "eks_node" {
  name = "eks-node-role"
}
EOF
```
