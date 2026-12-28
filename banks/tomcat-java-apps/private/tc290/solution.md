```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-loyalty.service
[Unit]
Description=Apache Tomcat for loyalty
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-loyalty/bin/startup.sh
ExecStop=/opt/tomcat-loyalty/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
