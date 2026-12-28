```bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/accounts.ini
[uwsgi]
socket = 127.0.0.1:8661
processes = 4
threads = 2
vacuum = true
die-on-term = true
EOF
```
