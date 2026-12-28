```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/api.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: api
spec:
  type: service
  owner: team-api
EOF
```
