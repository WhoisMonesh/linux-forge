```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/kiosk.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-kiosk
spec:
  limits:
    cpu: "100"
EOF
```
