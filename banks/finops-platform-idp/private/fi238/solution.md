```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/img.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-img
spec:
  limits:
    cpu: "100"
EOF
```
