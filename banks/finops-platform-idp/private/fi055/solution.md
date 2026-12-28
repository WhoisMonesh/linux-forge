```bash
mkdir -p /opt/idp/backstage
cat <<'EOF' > /opt/idp/backstage/job.yaml
apiVersion: backstage.io/v1alpha1
kind: Component
metadata:
  name: job
spec:
  type: service
  owner: team-job
EOF
```
