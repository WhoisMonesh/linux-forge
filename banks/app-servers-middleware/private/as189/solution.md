```bash
mkdir -p /etc/uwsgi/apps-available
cat <<'EOF' > /etc/uwsgi/apps-available/finance.ini
[uwsgi]
socket = 127.0.0.1:8689
processes = 4
threads = 2
vacuum = true
die-on-term = true
EOF
```
