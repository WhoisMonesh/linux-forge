```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/arch.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-arch
spec:
  limits:
    cpu: "100"
EOF
```
