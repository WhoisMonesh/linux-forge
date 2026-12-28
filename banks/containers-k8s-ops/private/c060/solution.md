```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/configmap-app-cfg.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: app-cfg
  namespace: prod
EOF
```
