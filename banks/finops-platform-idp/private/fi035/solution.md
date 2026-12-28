```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/fed.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: fed
spec:
  type: service
  owner: team-fed
EOF
```
