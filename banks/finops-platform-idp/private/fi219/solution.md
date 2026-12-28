```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/evt.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-evt
spec:
  limits:
    cpu: "100"
EOF
```
