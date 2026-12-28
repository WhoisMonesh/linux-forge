```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/role-pod-reader.yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata:
  name: pod-reader
  namespace: prod
EOF
```
