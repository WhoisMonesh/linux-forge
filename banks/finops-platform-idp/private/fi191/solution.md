```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/app.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-app
spec:
  limits:
    cpu: "100"
EOF
```
