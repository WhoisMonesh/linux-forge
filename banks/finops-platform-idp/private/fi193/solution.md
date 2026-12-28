```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/auth.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-auth
spec:
  limits:
    cpu: "100"
EOF
```
