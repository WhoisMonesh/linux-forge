```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/geo.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: geo
spec:
  type: service
  owner: team-geo
EOF
```
