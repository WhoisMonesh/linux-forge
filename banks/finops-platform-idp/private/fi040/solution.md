```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/form.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: form
spec:
  type: service
  owner: team-form
EOF
```
