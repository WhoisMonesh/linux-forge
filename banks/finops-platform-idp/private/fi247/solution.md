```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/mesh.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-mesh
spec:
  limits:
    cpu: "100"
EOF
```
