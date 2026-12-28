```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/mail.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: mail
spec:
  type: service
  owner: team-mail
EOF
```
