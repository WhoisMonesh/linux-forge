```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/flag.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-flag
spec:
  limits:
    cpu: "100"
EOF
```
