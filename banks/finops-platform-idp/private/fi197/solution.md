```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/bill.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-bill
spec:
  limits:
    cpu: "100"
EOF
```
