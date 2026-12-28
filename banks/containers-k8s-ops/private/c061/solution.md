```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/configmap-nginx-cfg.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: nginx-cfg
  namespace: prod
EOF
```
