```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/daemonset-fluentbit-ds.yaml
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: fluentbit-ds
  namespace: prod
EOF
```
