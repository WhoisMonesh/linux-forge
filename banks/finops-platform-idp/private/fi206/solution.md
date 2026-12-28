```bash
mkdir -p /opt/idp/karpenter
cat <<'EOF' > /opt/idp/karpenter/chat.yaml
apiVersion: karpenter.sh/v1
kind: NodePool
metadata:
  name: pool-chat
spec:
  limits:
    cpu: "100"
EOF
```
