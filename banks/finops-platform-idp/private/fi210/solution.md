```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/core.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-core
spec:
  limits:
    cpu: "100"
EOF
```
