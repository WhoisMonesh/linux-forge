```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/batch.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-batch
spec:
  limits:
    cpu: "100"
EOF
```
