```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/calc.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-calc
spec:
  limits:
    cpu: "100"
EOF
```
