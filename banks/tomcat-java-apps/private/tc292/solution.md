```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-maps.service
[Unit]
Description=Apache Tomcat for maps
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-maps/bin/startup.sh
ExecStop=/opt/tomcat-maps/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
