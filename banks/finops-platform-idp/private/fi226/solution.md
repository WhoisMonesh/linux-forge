```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/form.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-form
spec:
  limits:
    cpu: "100"
EOF
```
