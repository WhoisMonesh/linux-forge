```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/bak.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-bak
spec:
  limits:
    cpu: "100"
EOF
```
