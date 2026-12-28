```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/db.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: db
spec:
  type: service
  owner: team-db
EOF
```
