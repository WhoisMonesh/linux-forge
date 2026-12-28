```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/gql.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: gql
spec:
  type: service
  owner: team-gql
EOF
```
