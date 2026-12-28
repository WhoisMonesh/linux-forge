```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/crm.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: crm
spec:
  type: service
  owner: team-crm
EOF
```
