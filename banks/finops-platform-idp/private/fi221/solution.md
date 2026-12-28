```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/fed.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-fed
spec:
  limits:
    cpu: "100"
EOF
```
