```bash
mkdir -p /etc/samba/conf.d
cat <<'EOF' > /etc/samba/conf.d/form.conf
[form]
  path = /srv/smb/form
  read only = no
  valid users = @form
EOF
```
