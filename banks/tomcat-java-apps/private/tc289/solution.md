```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-links.service
[Unit]
Description=Apache Tomcat for links
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-links/bin/startup.sh
ExecStop=/opt/tomcat-links/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
