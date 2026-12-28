```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/crm.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-crm
spec:
  limits:
    cpu: "100"
EOF
```
