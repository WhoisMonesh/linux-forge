```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/watch-mesh.path
[Unit]
Description=Watch mesh
[Path]
PathChanged=/opt/watch/mesh
[Install]
WantedBy=multi-user.target
EOF
```
