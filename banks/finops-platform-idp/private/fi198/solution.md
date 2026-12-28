```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/blob.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-blob
spec:
  limits:
    cpu: "100"
EOF
```
