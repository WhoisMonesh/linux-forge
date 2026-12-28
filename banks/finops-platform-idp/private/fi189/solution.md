```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/alert.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-alert
spec:
  limits:
    cpu: "100"
EOF
```
