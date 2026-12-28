```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-gql.path
[Unit]
Description=Watch gql
[Path]
PathChanged=/opt/watch/gql
[Install]
WantedBy=multi-user.target
EOF
```
