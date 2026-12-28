```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cdn.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cdn
spec:
  limits:
    cpu: "100"
EOF
```
