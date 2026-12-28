```bash
mkdir -p /etc/systemd/system
cat <<'EOF' > /etc/systemd/system/tomcat-catalog.service
[Unit]
Description=Apache Tomcat for catalog
After=network.target
[Service]
Type=forking
User=tomcat
ExecStart=/opt/tomcat-catalog/bin/startup.sh
ExecStop=/opt/tomcat-catalog/bin/shutdown.sh
Restart=on-failure
[Install]
WantedBy=multi-user.target
EOF
```
