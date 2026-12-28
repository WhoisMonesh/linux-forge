```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/db.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-db
spec:
  limits:
    cpu: "100"
EOF
```
