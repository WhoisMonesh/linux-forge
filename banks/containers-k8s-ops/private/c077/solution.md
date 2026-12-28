```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/rolebinding-bind-reader.yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: RoleBinding
metadata:
  name: bind-reader
  namespace: prod
EOF
```
