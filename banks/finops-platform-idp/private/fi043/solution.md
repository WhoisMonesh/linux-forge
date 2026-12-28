```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/git.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: git
spec:
  type: service
  owner: team-git
EOF
```
