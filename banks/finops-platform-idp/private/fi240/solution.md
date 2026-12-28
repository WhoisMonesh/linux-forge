```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/inv.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-inv
spec:
  limits:
    cpu: "100"
EOF
```
