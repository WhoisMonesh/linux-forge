```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/auth.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: auth
spec:
  type: service
  owner: team-auth
EOF
```
