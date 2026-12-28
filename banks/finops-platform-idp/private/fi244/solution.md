```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/log.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-log
spec:
  limits:
    cpu: "100"
EOF
```
