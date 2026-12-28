```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-billing.service
[Unit]
Description=Apache Tomcat for billing
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-billing/bin/startup.sh
ExecStop=/opt/tomcat-billing/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
