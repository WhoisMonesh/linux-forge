```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/flow.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-flow
spec:
  limits:
    cpu: "100"
EOF
```
