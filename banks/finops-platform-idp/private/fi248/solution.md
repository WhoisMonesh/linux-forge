```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/meta.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-meta
spec:
  limits:
    cpu: "100"
EOF
```
