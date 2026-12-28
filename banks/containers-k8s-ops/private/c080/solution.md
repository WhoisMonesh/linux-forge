```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/persistentvolumeclaim-data-pvc.yaml
apiVersion: v1
kind: PersistentVolumeClaim
metadata:
  name: data-pvc
  namespace: prod
EOF
```
