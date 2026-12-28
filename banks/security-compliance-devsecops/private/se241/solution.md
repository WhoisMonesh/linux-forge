```bash
mkdir -p /etc/apparmor.d/local
cat <<'EOF' > /etc/apparmor.d/local/job
# AppArmor profile for job
/usr/local/bin/job rix,
/var/log/job.log rw,
EOF
```
