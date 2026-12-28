```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/app.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: app
spec:
  type: service
  owner: team-app
EOF
```
