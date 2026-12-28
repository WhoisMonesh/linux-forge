```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/secret-tls-cert.yaml
apiVersion: v1
kind: Secret
metadata:
  name: tls-cert
  namespace: prod
EOF
```
