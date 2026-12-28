```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/networkpolicy-allow-web.yaml
apiVersion: networking.k8s.io/v1
kind: NetworkPolicy
metadata:
  name: allow-web
  namespace: prod
EOF
```
