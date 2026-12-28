```bash
mkdir -p /opt/terraform/resources
cat <<'EOF' > /opt/terraform/resources/aws_eks_cluster_core.tf
resource "aws_eks_cluster" "core" {
  name = "prod-eks"
}
EOF
```
