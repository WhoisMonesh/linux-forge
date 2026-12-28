```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/file.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: file
spec:
  type: service
  owner: team-file
EOF
```
