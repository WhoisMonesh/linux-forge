```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cron.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cron
spec:
  limits:
    cpu: "100"
EOF
```
