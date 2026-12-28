```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/hr.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: hr
spec:
  type: service
  owner: team-hr
EOF
```
