```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cache.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cache
spec:
  type: service
  owner: team-cache
EOF
```
