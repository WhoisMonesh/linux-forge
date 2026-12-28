```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/edge.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-edge
spec:
  limits:
    cpu: "100"
EOF
```
