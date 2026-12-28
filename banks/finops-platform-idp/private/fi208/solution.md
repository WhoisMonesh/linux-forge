```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cli.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cli
spec:
  limits:
    cpu: "100"
EOF
```
