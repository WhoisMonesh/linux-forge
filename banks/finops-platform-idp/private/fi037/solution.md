```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/fin.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: fin
spec:
  type: service
  owner: team-fin
EOF
```
