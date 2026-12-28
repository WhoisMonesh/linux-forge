```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/exp.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-exp
spec:
  limits:
    cpu: "100"
EOF
```
