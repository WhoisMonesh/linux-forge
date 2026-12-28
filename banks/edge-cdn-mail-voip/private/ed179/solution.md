```bash
mkdir -p /etc/squid/conf.d
cat <<'EOF' > /etc/squid/conf.d/job.conf
acl allow_job dstdomain .job.internal
http_access allow allow_job
EOF
```
