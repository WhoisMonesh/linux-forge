```bash
mkdir -p /etc/postfix/maps
cat <<'EOF' > /etc/postfix/maps/job.cf
job.corp.internal smtp:[10.40.1.64]:25
EOF
```
