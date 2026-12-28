```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/map.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: map
spec:
  type: service
  owner: team-map
EOF
```
