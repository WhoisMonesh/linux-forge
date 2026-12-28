```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-events.service
[Unit]
Description=Apache Tomcat for events
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-events/bin/startup.sh
ExecStop=/opt/tomcat-events/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
