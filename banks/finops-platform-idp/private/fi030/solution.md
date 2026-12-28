```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/docs.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: docs
spec:
  type: service
  owner: team-docs
EOF
```
