```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/idx.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: idx
spec:
  type: service
  owner: team-idx
EOF
```
