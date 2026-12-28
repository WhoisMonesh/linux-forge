```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/job.conf
[job]
  path = /srv/smb/job
  read only = no
  valid users = @job
EOF
```
