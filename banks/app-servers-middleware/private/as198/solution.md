```bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/helpdesk.ini
[uwsgi]
socket = 127.0.0.1:8698
processes = 4
threads = 2
vacuum = true
die-on-term = true
EOF
```
