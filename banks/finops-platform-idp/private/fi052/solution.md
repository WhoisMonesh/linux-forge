```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/img.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: img
spec:
  type: service
  owner: team-img
EOF
```
