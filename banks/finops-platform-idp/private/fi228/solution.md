```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/geo.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-geo
spec:
  limits:
    cpu: "100"
EOF
```
