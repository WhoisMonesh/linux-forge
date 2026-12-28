```bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/dashboard.ini
[uwsgi]
socket = 127.0.0.1:8679
processes = 4
threads = 2
vacuum = true
die-on-term = true
EOF
```
