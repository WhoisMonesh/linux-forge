```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/acct.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: acct
spec:
  type: service
  owner: team-acct
EOF
```
