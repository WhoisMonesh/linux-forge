```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-partner.service
[Unit]
Description=Apache Tomcat for partner
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-partner/bin/startup.sh
ExecStop=/opt/tomcat-partner/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
