```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/meta.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: meta
spec:
  type: service
  owner: team-meta
EOF
```
