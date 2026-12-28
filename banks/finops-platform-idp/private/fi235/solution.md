```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/hr.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-hr
spec:
  limits:
    cpu: "100"
EOF
```
