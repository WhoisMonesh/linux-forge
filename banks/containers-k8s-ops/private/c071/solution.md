```bash
mkdir -p /opt/k8s
cat <<'EOF' > /opt/k8s/job-db-migrate.yaml
apiVersion: batch/v1
kind: Job
metadata:
  name: db-migrate
  namespace: prod
EOF
```
