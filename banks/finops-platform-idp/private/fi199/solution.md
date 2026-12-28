```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/boot.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-boot
spec:
  limits:
    cpu: "100"
EOF
```
