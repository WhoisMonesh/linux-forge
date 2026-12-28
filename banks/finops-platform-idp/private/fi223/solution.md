```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/fin.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-fin
spec:
  limits:
    cpu: "100"
EOF
```
