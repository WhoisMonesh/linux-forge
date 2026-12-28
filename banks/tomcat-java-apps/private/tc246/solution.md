```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-audit.service
[Unit]
Description=Apache Tomcat for audit
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-audit/bin/startup.sh
ExecStop=/opt/tomcat-audit/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
