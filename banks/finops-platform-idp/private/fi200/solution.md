```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/bus.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-bus
spec:
  limits:
    cpu: "100"
EOF
```
