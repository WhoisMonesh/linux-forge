```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ing.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-ing
spec:
  limits:
    cpu: "100"
EOF
```
