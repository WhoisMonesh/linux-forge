```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/batch.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: batch
spec:
  type: service
  owner: team-batch
EOF
```
