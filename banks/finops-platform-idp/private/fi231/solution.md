```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/grpc.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-grpc
spec:
  limits:
    cpu: "100"
EOF
```
