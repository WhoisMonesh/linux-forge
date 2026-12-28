```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/mail.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-mail
spec:
  limits:
    cpu: "100"
EOF
```
