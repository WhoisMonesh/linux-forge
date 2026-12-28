```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/ha.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-ha
spec:
  limits:
    cpu: "100"
EOF
```
