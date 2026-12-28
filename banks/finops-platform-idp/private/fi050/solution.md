```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/iam.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: iam
spec:
  type: service
  owner: team-iam
EOF
```
