```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ci.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-ci
spec:
  limits:
    cpu: "100"
EOF
```
