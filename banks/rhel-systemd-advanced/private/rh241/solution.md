```bash
mkdir -p /etc/tmpfiles.d
cat <<'EOF' > /etc/tmpfiles.d/job.conf
d /run/job 0750 root root 1d
EOF
```
