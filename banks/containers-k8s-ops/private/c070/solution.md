```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/daemonset-node-exp-ds.yaml
apiVersion: apps/v1
kind: DaemonSet
metadata:
  name: node-exp-ds
  namespace: prod
EOF
```
