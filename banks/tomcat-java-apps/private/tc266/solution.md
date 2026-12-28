```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-export.service
[Unit]
Description=Apache Tomcat for export
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-export/bin/startup.sh
ExecStop=/opt/tomcat-export/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
