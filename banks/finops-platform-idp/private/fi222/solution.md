```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/file.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-file
spec:
  limits:
    cpu: "100"
EOF
```
