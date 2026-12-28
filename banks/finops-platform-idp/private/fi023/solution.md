```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cms.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cms
spec:
  type: service
  owner: team-cms
EOF
```
