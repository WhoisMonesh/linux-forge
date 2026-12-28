```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/fw.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-fw
spec:
  limits:
    cpu: "100"
EOF
```
