```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-kiosk.service
[Unit]
Description=Apache Tomcat for kiosk
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-kiosk/bin/startup.sh
ExecStop=/opt/tomcat-kiosk/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
