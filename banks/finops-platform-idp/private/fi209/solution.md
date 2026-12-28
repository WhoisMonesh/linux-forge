```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/cms.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-cms
spec:
  limits:
    cpu: "100"
EOF
```
