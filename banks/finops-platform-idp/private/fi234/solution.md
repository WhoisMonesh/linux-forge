```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/hook.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-hook
spec:
  limits:
    cpu: "100"
EOF
```
