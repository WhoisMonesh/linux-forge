```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/hook.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: hook
spec:
  type: service
  owner: team-hook
EOF
```
