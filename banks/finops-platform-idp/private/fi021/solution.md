```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/ci.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: ci
spec:
  type: service
  owner: team-ci
EOF
```
