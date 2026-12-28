```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/auto.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-auto
spec:
  limits:
    cpu: "100"
EOF
```
