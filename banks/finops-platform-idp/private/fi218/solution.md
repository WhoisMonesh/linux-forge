```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/etl.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-etl
spec:
  limits:
    cpu: "100"
EOF
```
