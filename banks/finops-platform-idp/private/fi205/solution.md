```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cert.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cert
spec:
  limits:
    cpu: "100"
EOF
```
