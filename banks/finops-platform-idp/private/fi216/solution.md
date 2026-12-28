```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/docs.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-docs
spec:
  limits:
    cpu: "100"
EOF
```
