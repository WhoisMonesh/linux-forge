```bash
mkdir -p /etc/kong/routes
cat <<'EOF' > /etc/kong/routes/job.yaml
_format_version: "3.0"
services:
  - name: job-svc
    url: http://127.0.0.1:8654
EOF
```
