```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cache.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cache
spec:
  limits:
    cpu: "100"
EOF
```
