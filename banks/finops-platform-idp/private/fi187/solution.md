```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/acct.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-acct
spec:
  limits:
    cpu: "100"
EOF
```
