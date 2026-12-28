```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-finance.service
[Unit]
Description=Apache Tomcat for finance
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-finance/bin/startup.sh
ExecStop=/opt/tomcat-finance/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
