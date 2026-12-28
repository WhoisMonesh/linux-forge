```bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/audit.ini
[uwsgi]
socket = 127.0.0.1:8666
processes = 4
threads = 2
vacuum = true
die-on-term = true
EOF
```
