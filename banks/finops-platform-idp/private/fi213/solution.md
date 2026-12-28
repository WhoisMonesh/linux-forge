```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/data.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-data
spec:
  limits:
    cpu: "100"
EOF
```
