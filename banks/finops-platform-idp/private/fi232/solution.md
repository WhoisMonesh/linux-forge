```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/gw.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-gw
spec:
  limits:
    cpu: "100"
EOF
```
