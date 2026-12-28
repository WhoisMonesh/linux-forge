```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/map.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-map
spec:
  limits:
    cpu: "100"
EOF
```
