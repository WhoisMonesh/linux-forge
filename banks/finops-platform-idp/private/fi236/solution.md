```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/iam.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-iam
spec:
  limits:
    cpu: "100"
EOF
```
