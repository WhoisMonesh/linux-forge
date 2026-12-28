```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cert.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cert
spec:
  type: service
  owner: team-cert
EOF
```
