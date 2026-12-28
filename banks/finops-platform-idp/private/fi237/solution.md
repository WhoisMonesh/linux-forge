```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/idx.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-idx
spec:
  limits:
    cpu: "100"
EOF
```
