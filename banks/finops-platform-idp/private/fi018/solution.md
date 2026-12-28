```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cdn.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cdn
spec:
  type: service
  owner: team-cdn
EOF
```
