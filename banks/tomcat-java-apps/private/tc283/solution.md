```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-inventory.service
[Unit]
Description=Apache Tomcat for inventory
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-inventory/bin/startup.sh
ExecStop=/opt/tomcat-inventory/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
