```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/ing.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: ing
spec:
  type: service
  owner: team-ing
EOF
```
