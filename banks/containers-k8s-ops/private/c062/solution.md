```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/configmap-env-cfg.yaml
apiVersion: v1
kind: ConfigMap
metadata:
  name: env-cfg
  namespace: prod
EOF
```
