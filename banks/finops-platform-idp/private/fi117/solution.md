```bash
mkdir -p /opt/idp/crossplane
cat <<'EOF' > /opt/idp/crossplane/job.yaml
apiVersion: platform.internal/v1
kind: XDatabase
metadata:
  name: job-db
spec:
  storageGB: 50
EOF
```
