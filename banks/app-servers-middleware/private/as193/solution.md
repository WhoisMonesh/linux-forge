```bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/fraud.ini
[uwsgi]
socket = 127.0.0.1:8693
processes = 4
threads = 2
vacuum = true
die-on-term = true
EOF
```
