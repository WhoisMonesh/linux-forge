```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/adm.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-adm
spec:
  limits:
    cpu: "100"
EOF
```
