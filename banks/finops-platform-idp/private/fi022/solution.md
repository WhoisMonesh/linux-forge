```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/cli.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: cli
spec:
  type: service
  owner: team-cli
EOF
```
