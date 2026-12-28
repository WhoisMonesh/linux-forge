```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-invoice.service
[Unit]
Description=Apache Tomcat for invoice
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-invoice/bin/startup.sh
ExecStop=/opt/tomcat-invoice/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
