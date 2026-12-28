```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/api.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-api
spec:
  limits:
    cpu: "100"
EOF
```
