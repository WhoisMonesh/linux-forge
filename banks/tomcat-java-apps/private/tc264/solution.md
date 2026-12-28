```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-erp.service
[Unit]
Description=Apache Tomcat for erp
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-erp/bin/startup.sh
ExecStop=/opt/tomcat-erp/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
