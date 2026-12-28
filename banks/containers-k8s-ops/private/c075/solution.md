```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/serviceaccount-ci-bot.yaml
apiVersion: v1
kind: ServiceAccount
metadata:
  name: ci-bot
  namespace: prod
EOF
```
